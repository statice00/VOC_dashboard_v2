import type { NextConfig } from 'next';

const nextConfig: NextConfig = {
  /* config options here */
  eslint: {
    ignoreDuringBuilds: true,
  },
  images: {
    remotePatterns: [
      {
        hostname: '**',
      },
    ],
  },
  env: {
    NEXT_PUBLIC_SUPABASE_URL: 'https://zoactsdgxmkpozhcknsb.supabase.co',
    NEXT_PUBLIC_SUPABASE_ANON_KEY: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InpvYWN0c2RneG1rcG96aGNrbnNiIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTIwMzM5MzgsImV4cCI6MjA2NzYwOTkzOH0.56pBIq9AkxEIAy1kjdDqcxMnBhknDJSuuYmjBagoNfc',
  },
};

export default nextConfig;
