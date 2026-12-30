-- phase-1-sql-foundations/exercises/07-uuid-vs-identity.sql
-- Week 3, Day 1: identity vs uuid v4 vs uuid v7. TEMP table: safe to re-run.
\set ON_ERROR_STOP 0
\set VERBOSITY verbose
DROP TABLE IF EXISTS pg_temp.ids;

CREATE TEMP TABLE ids (
  seq   bigint GENERATED ALWAYS AS IDENTITY,
  v4    uuid NOT NULL DEFAULT gen_random_uuid(),
  v7    uuid NOT NULL DEFAULT uuidv7(),
  label text NOT NULL
);

-- three rows, a few milliseconds apart
INSERT INTO ids (label) VALUES ('first');
SELECT pg_sleep(0.01);
INSERT INTO ids (label) VALUES ('second');
SELECT pg_sleep(0.01);
INSERT INTO ids (label) VALUES ('third');

-- Q1: sort by each kind of id
SELECT label FROM ids ORDER BY v4;
SELECT label FROM ids ORDER BY v7;

-- Q2: what's inside a v7 uuid
SELECT label, v7, uuid_extract_timestamp(v7) AS created_at FROM ids ORDER BY seq;

-- Q3: storage size in bytes
SELECT pg_column_size(seq) AS bigint_bytes, pg_column_size(v4) AS uuid_bytes FROM ids LIMIT 1;

-- Observed (PostgreSQL 18.7):
--   ORDER BY v4 gave second, first, third (random: no order promised)
--   ORDER BY v7 gave first, second, third (the leading bits are a timestamp)
--   uuid_extract_timestamp(v7) returns the creation moment, readable by anyone with the id
--   bigint = 8 bytes, uuid = 16 bytes (also in every index and FK that references it)
-- Pattern: bigint identity as the internal PK; a separate UNIQUE uuid column for public ids
