import React, { useRef } from 'react';

export default function RichTextEditor({ value, onChange, placeholder, rows = 3, className, style, required }) {
  const textareaRef = useRef(null);

  const insertTag = (tag) => {
    const textarea = textareaRef.current;
    if (!textarea) return;

    const start = textarea.selectionStart;
    const end = textarea.selectionEnd;
    const selectedText = value.substring(start, end);
    const beforeText = value.substring(0, start);
    const afterText = value.substring(end);

    let newText = '';
    let newCursorPos = 0;

    if (selectedText) {
      // Wrap selected text
      newText = `${beforeText}<${tag}>${selectedText}</${tag}>${afterText}`;
      newCursorPos = end + tag.length * 2 + 5; // <tag></tag> is tag.length * 2 + 5 chars
    } else {
      // Insert empty tags and place cursor between them
      newText = `${beforeText}<${tag}></${tag}>${afterText}`;
      newCursorPos = start + tag.length + 2; // <tag>
    }

    // Call onChange with pseudo-event
    onChange({ target: { value: newText } });

    // After state update, set cursor position (setTimeout ensures it runs after render)
    setTimeout(() => {
      textarea.focus();
      textarea.setSelectionRange(newCursorPos, newCursorPos);
    }, 10);
  };

  return (
    <div style={{ position: 'relative', width: '100%', display: 'flex', flexDirection: 'column' }}>
      <div 
        style={{ 
          display: 'flex', gap: '4px', background: 'var(--bg-secondary)', 
          padding: '4px 8px', border: '1px solid var(--border-color)', 
          borderBottom: 'none', borderTopLeftRadius: '8px', borderTopRightRadius: '8px',
          alignItems: 'center'
        }}
      >
        <span style={{ fontSize: '0.75rem', color: 'var(--text-muted)', marginRight: 'auto', fontWeight: 600 }}>Format:</span>
        <button 
          type="button" 
          onClick={() => insertTag('sup')}
          style={{ 
            background: 'var(--bg-card)', border: '1px solid var(--border-color)', 
            borderRadius: '4px', padding: '2px 8px', fontSize: '0.8rem', cursor: 'pointer',
            color: 'var(--text-primary)', fontWeight: 600
          }}
          title="Superscript (e.g. x²)"
        >
          x²
        </button>
        <button 
          type="button" 
          onClick={() => insertTag('sub')}
          style={{ 
            background: 'var(--bg-card)', border: '1px solid var(--border-color)', 
            borderRadius: '4px', padding: '2px 8px', fontSize: '0.8rem', cursor: 'pointer',
            color: 'var(--text-primary)', fontWeight: 600
          }}
          title="Subscript (e.g. H₂O)"
        >
          x₂
        </button>
      </div>
      <textarea
        ref={textareaRef}
        className={className}
        rows={rows}
        placeholder={placeholder}
        value={value}
        onChange={onChange}
        required={required}
        style={{ 
          ...style, 
          borderTopLeftRadius: 0, borderTopRightRadius: 0 
        }}
      />
    </div>
  );
}
