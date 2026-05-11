/** @type {import('next').NextConfig} */
const nextConfig = {
  // NOTE: Do NOT set output:'standalone' — that mode is for Docker/self-hosted only.
  // Vercel's serverless runtime handles the output format itself.

  // Packages with native Node.js bindings must NOT be bundled by webpack.
  // In Next.js 14 the key is experimental.serverComponentsExternalPackages
  // (renamed to serverExternalPackages in Next.js 15).
  experimental: {
    serverComponentsExternalPackages: ['firebase-admin', 'pdf2json', 'pdfkit'],
  },

  images: {
    remotePatterns: [
      {
        protocol: 'https',
        hostname: 'drive.google.com',
      },
      {
        protocol: 'https',
        hostname: 'lh3.googleusercontent.com',
      },
      {
        protocol: 'https',
        hostname: '*.googleusercontent.com',
      },
    ],
  },

  async headers() {
    return [
      {
        source: '/(.*)',
        headers: [
          {
            key: 'X-Content-Type-Options',
            value: 'nosniff',
          },
          {
            key: 'X-Frame-Options',
            value: 'SAMEORIGIN',
          },
          {
            // Required for Firebase signInWithPopup — allows the page to retain
            // access to the Google sign-in popup it opens while still
            // maintaining cross-origin isolation for other windows.
            key: 'Cross-Origin-Opener-Policy',
            value: 'same-origin-allow-popups',
          },
          {
            key: 'X-XSS-Protection',
            value: '1; mode=block',
          },
          {
            key: 'Referrer-Policy',
            value: 'strict-origin-when-cross-origin',
          },
          {
            key: 'Content-Security-Policy',
            value: [
              "default-src 'self'",
              "script-src 'self' 'unsafe-eval' 'unsafe-inline' https://apis.google.com",
              "style-src 'self' 'unsafe-inline' https://fonts.googleapis.com",
              "font-src 'self' https://fonts.gstatic.com",
              "img-src 'self' data: blob: https://drive.google.com https://*.googleusercontent.com https://*.google.com https://*.googleapis.com",
              "connect-src 'self' https://*.googleapis.com https://*.google.com https://*.neon.tech https://*.firebaseio.com https://identitytoolkit.googleapis.com https://securetoken.googleapis.com wss: wss://*.firebaseio.com",
              "frame-src https://accounts.google.com https://*.google.com https://gate-astra.firebaseapp.com https://*.firebaseapp.com",
            ].join('; '),
          },
        ],
      },
    ];
  },
};

export default nextConfig;
