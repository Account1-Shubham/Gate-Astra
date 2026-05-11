// Force Node.js runtime — pdf2json uses native Node bindings that are unavailable in Edge runtime.
export const runtime = 'nodejs';

import { NextResponse } from 'next/server';
import { requireAdmin } from '@/lib/adminCheck';
import PDFParser from 'pdf2json';

// Parse a single question block into structured fields
function parseQuestionBlock(rawText) {
  const optionRegex = /\(([A-Da-d])\)\s*|^([A-D])\.\s*/gm;

  const optionPositions = [];
  let match;
  while ((match = optionRegex.exec(rawText)) !== null) {
    const letter = (match[1] || match[2]).toUpperCase();
    optionPositions.push({ letter, index: match.index, fullMatch: match[0] });
  }

  if (optionPositions.length >= 2) {
    const questionText = rawText.substring(0, optionPositions[0].index).trim();
    const options = {};
    let trailingText = '';

    for (let i = 0; i < optionPositions.length; i++) {
      const start = optionPositions[i].index + optionPositions[i].fullMatch.length;
      const end = i + 1 < optionPositions.length ? optionPositions[i + 1].index : rawText.length;
      options[optionPositions[i].letter] = rawText.substring(start, end).trim();
    }

    const lastOpt = optionPositions[optionPositions.length - 1];
    const lastOptStart = lastOpt.index + lastOpt.fullMatch.length;
    const afterLastOpt = rawText.substring(lastOptStart).trim();
    const lastOptLines = afterLastOpt.split(/\r?\n/);
    if (lastOptLines.length > 2) {
      options[lastOpt.letter] = lastOptLines[0].trim();
      trailingText = lastOptLines.slice(1).join('\n').trim();
    }

    return {
      type: 'question',
      questionText,
      optionA: options['A'] || '',
      optionB: options['B'] || '',
      optionC: options['C'] || '',
      optionD: options['D'] || '',
      trailingText: trailingText || null,
    };
  }

  return {
    type: 'text',
    rawText: rawText.trim(),
  };
}

export async function POST(request) {
  try {
    const auth = await requireAdmin();
    if (!auth.authorized) {
      return NextResponse.json({ error: auth.error }, { status: auth.status });
    }

    const formData = await request.formData();
    const file = formData.get('file');

    if (!file || typeof file.arrayBuffer !== 'function') {
      return NextResponse.json({ error: 'No valid PDF file uploaded' }, { status: 400 });
    }

    if (!file.name || !file.name.toLowerCase().endsWith('.pdf')) {
      return NextResponse.json({ error: 'File must be a PDF' }, { status: 400 });
    }

    const arrayBuffer = await file.arrayBuffer();
    const buffer = Buffer.from(arrayBuffer);

    const rawText = await new Promise((resolve, reject) => {
      const pdfParser = new PDFParser(null, 1);
      pdfParser.on('pdfParser_dataError', errData => reject(errData.parserError));
      pdfParser.on('pdfParser_dataReady', () => {
        resolve(pdfParser.getRawTextContent());
      });
      pdfParser.parseBuffer(buffer);
    });

    if (!rawText || rawText.trim().length === 0) {
      return NextResponse.json({ error: 'Could not extract text. The PDF may be image-based.' }, { status: 400 });
    }

    const splitRegex = /((?:\r?\n|^)\s*(?:Q\.?\s*\d+|Question\s*\d+)[.):]*\s*)/gi;
    const parts = rawText.split(splitRegex);

    const chunks = [];

    if (parts[0] && parts[0].trim().length > 10) {
      chunks.push({ type: 'text', rawText: parts[0].trim(), id: crypto.randomUUID() });
    }

    for (let i = 1; i < parts.length; i += 2) {
      const title = (parts[i] || '').trim();
      const content = (parts[i + 1] || '').trim();
      const fullBlock = `${title}\n${content}`.trim();

      if (!fullBlock) continue;

      const parsed = parseQuestionBlock(content);

      if (parsed.type === 'question') {
        parsed.questionText = `${title} ${parsed.questionText}`.trim();
        parsed.id = crypto.randomUUID();
        chunks.push(parsed);

        if (parsed.trailingText) {
          chunks.push({ type: 'text', rawText: parsed.trailingText, id: crypto.randomUUID() });
          delete parsed.trailingText;
        }
      } else {
        chunks.push({ type: 'text', rawText: `${title}\n${parsed.rawText}`.trim(), id: crypto.randomUUID() });
      }
    }

    if (chunks.length === 0) {
      chunks.push({ type: 'text', rawText: rawText.substring(0, 5000), id: crypto.randomUUID() });
    }

    return NextResponse.json({
      message: `Extracted ${chunks.length} chunks (${chunks.filter(c => c.type === 'question').length} questions, ${chunks.filter(c => c.type === 'text').length} text blocks).`,
      chunks,
    });

  } catch (error) {
    console.error('PDF parsing error:', error);
    return NextResponse.json({ error: 'Failed to process PDF: ' + error.message }, { status: 500 });
  }
}
