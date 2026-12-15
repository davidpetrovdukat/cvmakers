-- A preview build of the EUR-only branch replaced the "Currency" enum in the
-- shared database with just 'EUR', so inserts using GBP or USD failed.
-- Put the values back; this is a no-op where they already exist.
ALTER TYPE "Currency" ADD VALUE IF NOT EXISTS 'GBP';
ALTER TYPE "Currency" ADD VALUE IF NOT EXISTS 'USD';
