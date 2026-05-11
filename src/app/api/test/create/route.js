import { NextResponse } from 'next/server';
import { getServerSession } from 'next-auth';
import { authOptions } from '@/lib/auth';
import prisma from '@/lib/prisma';

/* ──────────────────────────────────────────────────────────────────────────
   GLOBAL POOL CACHE
   We maintain a shuffled pool of question IDs per branch/subject-combo.
   Once exhausted the pool is re-shuffled so every possible test is shown
   before any repeats.
   ────────────────────────────────────────────────────────────────────────── */
const poolCache = new Map();
// { key: { pool: [{id,marks,questionType,subjectIsCommon}], cursor } }

/* 5-second link-dedup cache – within 5 s of the same user+criteria, we return
   the same question IDs but mint a brand-new Test row  */
const recentTests = new Map();
// { cacheKey: { questionIds: number[], expires: number } }

function shuffle(arr) {
  const a = [...arr];
  for (let i = a.length - 1; i > 0; i--) {
    const j = Math.floor(Math.random() * (i + 1));
    [a[i], a[j]] = [a[j], a[i]];
  }
  return a;
}

/* Return next `n` items from the circular shuffled pool */
function takeFromPool(pool, cursor, n) {
  const items = [];
  let c = cursor;
  while (items.length < n) {
    if (c >= pool.length) {
      // exhausted — re-shuffle
      const reshuffled = shuffle(pool);
      pool.length = 0;
      reshuffled.forEach((x) => pool.push(x));
      c = 0;
    }
    items.push(pool[c]);
    c++;
  }
  return { items, nextCursor: c };
}

/* ──────────────────────────────────────────────────────────────────────────
   SORT within a question list: MCQ → MSQ → NAT
   ────────────────────────────────────────────────────────────────────────── */
const typeOrder = { MCQ: 0, MSQ: 1, NAT: 2 };
function sortByType(arr) {
  return [...arr].sort(
    (a, b) => (typeOrder[a.questionType] ?? 3) - (typeOrder[b.questionType] ?? 3)
  );
}

/* ──────────────────────────────────────────────────────────────────────────
   STRUCTURED FULL-GATE SELECTION
   GA: 5×1-mark + 5×2-mark  (total 10)
   Technical: 25×1-mark (MCQ→MSQ→NAT) + 30×2-mark (MCQ→MSQ→NAT)  (total 55)
   Grand total: 65 questions, 100 marks
   ────────────────────────────────────────────────────────────────────────── */
async function selectFullTestQuestions(branchId, poolCacheKey) {
  // Only query DB if pool is cold (not yet initialised for this key)
  if (!poolCache.has(poolCacheKey)) {
    const where = branchId
      ? {
          subject: {
            OR: [{ branchId: parseInt(branchId) }, { isCommon: true }],
          },
        }
      : {};

    const all = await prisma.question.findMany({
      where,
      select: {
        id: true,
        marks: true,
        questionType: true,
        subject: { select: { isCommon: true } },
      },
    });

    // Separate GA vs Technical
    const ga = all.filter((q) => q.subject.isCommon);
    const tech = all.filter((q) => !q.subject.isCommon);

    poolCache.set(poolCacheKey, {
      ga1: { pool: shuffle(ga.filter((q) => q.marks === 1)), cursor: 0 },
      ga2: { pool: shuffle(ga.filter((q) => q.marks === 2)), cursor: 0 },
      tech1: { pool: shuffle(tech.filter((q) => q.marks === 1)), cursor: 0 },
      tech2: { pool: shuffle(tech.filter((q) => q.marks === 2)), cursor: 0 },
    });
  }

  const entry = poolCache.get(poolCacheKey);

  // Graceful counts (fallback if not enough questions)
  const ga1Count = Math.min(5, entry.ga1.pool.length || 1);
  const ga2Count = Math.min(5, entry.ga2.pool.length || 1);
  const tech1Count = Math.min(25, entry.tech1.pool.length || 1);
  const tech2Count = Math.min(30, entry.tech2.pool.length || 1);

  const pick = (sub, n) => {
    const { items, nextCursor } = takeFromPool(sub.pool, sub.cursor, n);
    sub.cursor = nextCursor;
    return items;
  };

  const ga1Questions = sortByType(pick(entry.ga1, ga1Count));
  const ga2Questions = sortByType(pick(entry.ga2, ga2Count));
  const tech1Questions = sortByType(pick(entry.tech1, tech1Count));
  const tech2Questions = sortByType(pick(entry.tech2, tech2Count));

  return [
    ...ga1Questions,
    ...ga2Questions,
    ...tech1Questions,
    ...tech2Questions,
  ];
}


/* ──────────────────────────────────────────────────────────────────────────
   STRUCTURED CUSTOM TEST SELECTION
   Order: GA-1m-MCQ → GA-1m-MSQ → GA-1m-NAT
        → GA-2m-MCQ → GA-2m-MSQ → GA-2m-NAT
        → Tech-1m-MCQ → Tech-1m-MSQ → Tech-1m-NAT
        → Tech-2m-MCQ → Tech-2m-MSQ → Tech-2m-NAT
   ────────────────────────────────────────────────────────────────────────── */
async function selectCustomQuestions(branchId, subjectIds, questionCount) {
  // Build filter — always include subject relation for isCommon check
  const where = {};
  if (subjectIds && subjectIds.length > 0) {
    where.subjectId = { in: subjectIds.map((id) => parseInt(id)) };
  } else if (branchId) {
    where.subject = {
      OR: [{ branchId: parseInt(branchId) }, { isCommon: true }],
    };
  }
  // (no filter = all branches + GA — user explicitly chose "All Branches")

  // Always fetch with subject.isCommon so we can split GA vs Technical
  const all = await prisma.question.findMany({
    where,
    select: {
      id: true,
      marks: true,
      questionType: true,
      subject: { select: { isCommon: true } },
    },
  });

  if (all.length === 0) return [];

  // Shuffle entire pool randomly so selection is unpredictable
  const shuffled = shuffle(all);
  const count = Math.min(parseInt(questionCount) || 10, shuffled.length);
  const selected = shuffled.slice(0, count);

  // ── Split into GA vs Technical ──
  const ga   = selected.filter(q => q.subject && q.subject.isCommon === true);
  const tech = selected.filter(q => !q.subject || q.subject.isCommon !== true);

  // ── Sort each bucket: 1-mark before 2-mark, MCQ→MSQ→NAT within each ──
  const orderBucket = (arr) => [
    ...sortByType(arr.filter(q => q.marks === 1)),
    ...sortByType(arr.filter(q => q.marks === 2)),
  ];

  // Final ordered sequence
  return [
    ...orderBucket(ga),
    ...orderBucket(tech),
  ];
}

/* ────────────────────────────────────────────────────────────────────────────
   COLLECT IMAGE URLS + MARKS in a single query
   ──────────────────────────────────────────────────────────────────────────── */
async function collectImageUrlsAndMarks(questionIds) {
  const questions = await prisma.question.findMany({
    where: { id: { in: questionIds } },
    select: {
      marks: true,
      questionImageUrl: true,
      optionAImageUrl: true,
      optionBImageUrl: true,
      optionCImageUrl: true,
      optionDImageUrl: true,
    },
  });

  const urls = new Set();
  let totalMarks = 0;
  for (const q of questions) {
    totalMarks += q.marks;
    [q.questionImageUrl, q.optionAImageUrl, q.optionBImageUrl, q.optionCImageUrl, q.optionDImageUrl]
      .filter(Boolean)
      .forEach((u) => urls.add(u));
  }
  return { imageUrls: [...urls], totalMarks };
}


/* ──────────────────────────────────────────────────────────────────────────
   POST /api/test/create
   ────────────────────────────────────────────────────────────────────────── */
/* ──────────────────────────────────────────────────────────────────────────
   GENERATE UNIQUE JOIN CODE
   ────────────────────────────────────────────────────────────────────────── */
function generateJoinCode() {
  const chars = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789'; // no 0/O/I/1 confusion
  let code = '';
  for (let i = 0; i < 6; i++) code += chars[Math.floor(Math.random() * chars.length)];
  return code;
}

async function uniqueJoinCode() {
  for (let attempt = 0; attempt < 10; attempt++) {
    const code = generateJoinCode();
    const existing = await prisma.test.findUnique({ where: { joinCode: code } });
    if (!existing) return code;
  }
  throw new Error('Could not generate unique join code');
}

export async function POST(request) {
  try {
    const session = await getServerSession(authOptions);
    if (!session) {
      return NextResponse.json({ error: 'Unauthorized' }, { status: 401 });
    }

    const { title, duration, questionCount, subjectIds, branchId, isFullTest, expiresAt, clientTimestamp } =
      await request.json();

    if (!title) {
      return NextResponse.json({ error: 'Title is required' }, { status: 400 });
    }

    /* ── Determine cache key for 5-second dedup ── */
    const userId = session.user.id;
    const dedupKey = `${userId}:${isFullTest ? 'full' : 'custom'}:${branchId || ''}:${(subjectIds || []).join(',')}:${questionCount || ''}`;
    const now = Date.now();

    let selectedIds = null;

    const cached = recentTests.get(dedupKey);
    if (cached && cached.expires > now) {
      selectedIds = cached.questionIds;
    }

    /* ── If not cached (or expired), pick new questions ── */
    if (!selectedIds) {
      const poolKey = `${isFullTest ? 'full' : 'custom'}:${branchId || 'all'}`;
      let selectedQuestions;

      if (isFullTest) {
        selectedQuestions = await selectFullTestQuestions(branchId, poolKey);
      } else {
        selectedQuestions = await selectCustomQuestions(branchId, subjectIds, questionCount);
      }

      if (selectedQuestions.length === 0) {
        return NextResponse.json(
          { error: 'No questions available for the selected criteria' },
          { status: 400 }
        );
      }

      selectedIds = selectedQuestions.map((q) => q.id);

      // Cache for 5 seconds
      recentTests.set(dedupKey, { questionIds: selectedIds, expires: now + 5000 });
      // Cleanup old entries
      for (const [k, v] of recentTests.entries()) {
        if (v.expires <= now) recentTests.delete(k);
      }
    }

    /* ── Always create a brand-new Test row (unique link) ── */
    const testDuration = isFullTest ? 180 : parseInt(duration) || 30;
    const joinCode = await uniqueJoinCode();
    const parsedExpiry = expiresAt ? new Date(expiresAt) : null;

    // Run test creation and image/marks collection in parallel
    const [test, { imageUrls, totalMarks }] = await Promise.all([
      prisma.test.create({
        data: {
          title,
          duration: testDuration,
          creatorId: userId,
          isFullTest: !!isFullTest,
          joinCode,
          expiresAt: parsedExpiry,
          questions: {
            create: selectedIds.map((qId, index) => ({
              questionId: qId,
              order: index + 1,
            })),
          },
        },
      }),
      collectImageUrlsAndMarks(selectedIds),
    ]);

    return NextResponse.json(
      {
        message: 'Test created successfully',
        testId: test.id,
        link: `/test/${test.id}`,
        joinCode,
        expiresAt: parsedExpiry ? parsedExpiry.toISOString() : null,
        questionCount: selectedIds.length,
        totalMarks,
        duration: testDuration,
        isFullTest: !!isFullTest,
        imageUrls,
        sections: isFullTest
          ? [
              { label: 'General Aptitude', start: 1, end: 10 },
              { label: 'Technical', start: 11, end: selectedIds.length },
            ]
          : null,
      },
      { status: 201 }
    );
  } catch (error) {
    console.error('Test creation error:', error);
    return NextResponse.json({ error: 'Failed to create test' }, { status: 500 });
  }
}
