export function parseImageUrl(url) {
  if (!url) return url;

  // Handle Google Drive share/view links
  if (url.includes('drive.google.com') || url.includes('docs.google.com')) {
    // Patterns:
    // https://drive.google.com/file/d/FILE_ID/view?usp=sharing
    // https://drive.google.com/open?id=FILE_ID
    // https://drive.google.com/uc?id=FILE_ID
    // https://drive.google.com/uc?export=view&id=FILE_ID
    let fileId = null;

    const filePathMatch = url.match(/\/file\/d\/([a-zA-Z0-9_-]+)/);
    if (filePathMatch) {
      fileId = filePathMatch[1];
    } else {
      const idParamMatch = url.match(/[?&]id=([a-zA-Z0-9_-]+)/);
      if (idParamMatch) fileId = idParamMatch[1];
    }

    if (fileId) {
      // Proxy the image through our Next.js backend to bypass client-side 3rd-party cookie blocks by Google Drive
      return `/api/imageProxy?id=${fileId}`;
    }
  }

  return url;
}
