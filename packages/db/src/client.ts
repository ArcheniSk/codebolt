/**
 * @codebolt/db — Prisma client singleton + re-exports.
 *
 * Use `db` everywhere instead of `new PrismaClient()` to avoid spawning a
 * connection pool per request (the classic Next.js dev-mode hot-reload trap).
 */

import { Prisma, PrismaClient } from '@prisma/client';

const globalForPrisma = globalThis as unknown as {
  __codeboltPrisma?: PrismaClient;
};

export const db =
  globalForPrisma.__codeboltPrisma ??
  new PrismaClient({
    log: process.env.NODE_ENV === 'development' ? ['warn', 'error'] : ['error'],
  });

if (process.env.NODE_ENV !== 'production') {
  globalForPrisma.__codeboltPrisma = db;
}

// Re-export the generated client + types so consumers have one import path.
export { Prisma };
export * from '@prisma/client';
