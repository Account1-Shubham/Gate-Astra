import React from 'react';

export default function FormattedText({ text }) {
  if (!text) return null;

  const createHtml = (str) => {
    // Escape standard HTML first so things like x < y don't break
    let escaped = str
      .replace(/&/g, '&amp;')
      .replace(/</g, '&lt;')
      .replace(/>/g, '&gt;');
    
    // Restore allowed safe tags
    escaped = escaped
      .replace(/&lt;sup&gt;/gi, '<sup>').replace(/&lt;\/sup&gt;/gi, '</sup>')
      .replace(/&lt;sub&gt;/gi, '<sub>').replace(/&lt;\/sub&gt;/gi, '</sub>');

    return { __html: escaped };
  };

  return <span dangerouslySetInnerHTML={createHtml(text)} />;
}
