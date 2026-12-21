-- phase-1-sql-foundations/exercises/05-boolean.sql
-- Week 2, Day 4: boolean and NULL as a third state. TEMP table: re-runnable.
\set ON_ERROR_STOP 0
\set VERBOSITY verbose

DROP TABLE IF EXISTS pg_temp.accounts;
CREATE TEMP TABLE accounts (
  name      text NOT NULL,
  is_active boolean
);

INSERT INTO accounts VALUES ('Zola', true), ('Mpho', false), ('Karin', NULL);

-- Q1
SELECT count(*) AS active   FROM accounts WHERE is_active;
-- Q2
SELECT count(*) AS inactive FROM accounts WHERE NOT is_active;
-- Q3
SELECT count(*) AS not_active FROM accounts WHERE is_active IS NOT TRUE;

-- Q4: Postgres accepts several spellings for true/false
INSERT INTO accounts VALUES ('Lena', 'yes'), ('Ravi', '0') RETURNING name, is_active;

-- Q5
INSERT INTO accounts VALUES ('Anna', 'maybe');

-- Observed (PostgreSQL 18.7):
--   active = 1, inactive = 1, but there are 3 rows: NULL is in neither count
--   IS NOT TRUE = 2 (false and NULL), the boolean version of IS DISTINCT FROM
--   'yes' / '0' are stored as t / f; 'maybe' fails with 22P02
-- Design: flags should be NOT NULL with a deliberate DEFAULT, so active + inactive = total
