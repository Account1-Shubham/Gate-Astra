import { NextResponse } from 'next/server';

export const dynamic = 'force-dynamic';

export async function GET(req) {
  const { searchParams } = new URL(req.url);
  const id = searchParams.get('id');

  if (!id) {
    return new NextResponse('Missing image ID', { status: 400 });
  }

  try {
    // Google Drive URL to fetch the image view
    const driveUrl = `https://drive.google.com/uc?export=view&id=${id}`;
    
    const response = await fetch(driveUrl, {
      headers: {
        'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36'
      },
      // Next.js fetch cache optionally
      cache: 'force-cache'
    });

    if (!response.ok) {
      throw new Error(`Google Drive returned ${response.status}`);
    }

    const contentType = response.headers.get('content-type') || 'image/jpeg';
    
    // If Google Drive returns HTML (e.g., cookie consent page or error), we shouldn't serve it as an image
    if (contentType.includes('text/html')) {
      throw new Error('Google Drive returned HTML instead of an image. Ensure the file is shared publicly.');
    }

    const imageBuffer = await response.arrayBuffer();

    // Stream the image back to the client with aggressive CDN cache headers
    return new NextResponse(imageBuffer, {
      headers: {
        'Content-Type': contentType,
        // s-maxage tells CDNs (like Vercel or Cloudflare) to cache this at their edge nodes globally
        // stale-while-revalidate prevents users from waiting if the cache expires
        'Cache-Control': 'public, max-age=86400, s-maxage=31536000, stale-while-revalidate=86400',
      },
    });

  } catch (error) {
    console.error('Image proxy error:', error);
    return new NextResponse('Failed to load image', { status: 500 });
  }
}
