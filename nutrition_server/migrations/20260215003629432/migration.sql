BEGIN;

--
-- ACTION ALTER TABLE
--
ALTER TABLE "todo" ADD COLUMN "description" text;
ALTER TABLE "todo" ADD COLUMN "isStarred" boolean;
ALTER TABLE "todo" ADD COLUMN "createdAt" timestamp without time zone;
ALTER TABLE "todo" ADD COLUMN "updatedAt" timestamp without time zone;
ALTER TABLE "todo" ADD COLUMN "dueDate" timestamp without time zone;
ALTER TABLE "todo" ADD COLUMN "completedAt" timestamp without time zone;
ALTER TABLE "todo" ADD COLUMN "priority" bigint;
ALTER TABLE "todo" ADD COLUMN "category" text;
ALTER TABLE "todo" ADD COLUMN "tags" json;
ALTER TABLE "todo" ADD COLUMN "userId" bigint;
ALTER TABLE "todo" ADD COLUMN "color" text;
ALTER TABLE "todo" ADD COLUMN "reminder" timestamp without time zone;
ALTER TABLE "todo" ADD COLUMN "position" bigint;
CREATE INDEX "userId_idx" ON "todo" USING btree ("userId");
CREATE INDEX "dueDate_idx" ON "todo" USING btree ("dueDate");
CREATE INDEX "completed_idx" ON "todo" USING btree ("completed");

--
-- MIGRATION VERSION FOR nutrition
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('nutrition', '20260215003629432', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260215003629432', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20260129180959368', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260129180959368', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_idp
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_idp', '20260129181124635', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260129181124635', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_core
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_core', '20260129181112269', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260129181112269', "timestamp" = now();


COMMIT;
