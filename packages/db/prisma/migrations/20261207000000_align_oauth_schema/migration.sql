-- Align the database with the Prisma schema.
--
-- The OAuth migration created `VerificationToken` with `token` as the primary
-- key, while the Prisma model declares `token @unique` plus a composite
-- `@@unique([identifier, token])`. `User.onboardingComplete` and the nullable
-- `User.passwordHash` were added to the schema without a matching migration.

-- AlterTable
ALTER TABLE "User" ADD COLUMN IF NOT EXISTS "onboardingComplete" BOOLEAN NOT NULL DEFAULT true,
ALTER COLUMN "passwordHash" DROP NOT NULL;

-- AlterTable: replace the primary key with the schema-declared unique index.
ALTER TABLE "VerificationToken" DROP CONSTRAINT IF EXISTS "VerificationToken_pkey";

-- CreateIndex
CREATE UNIQUE INDEX IF NOT EXISTS "VerificationToken_token_key" ON "VerificationToken"("token");
