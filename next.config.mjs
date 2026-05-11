/** @type {import('next').NextConfig} */
const nextConfig = {
  output: 'standalone',
  // firebase-admin uses native Node modules — must NOT be bundled by webpack
  serverExternalPackages: ['firebase-admin'],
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
            key: 'Content-Security-Policy',
            value: "img-src 'self' data: blob: https://drive.google.com https://*.googleusercontent.com https://*.google.com https://*.googleapis.com;",
          },
        ],
      },
    ];
  },
};

export default nextConfig;
