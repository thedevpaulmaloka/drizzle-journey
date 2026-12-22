-- phase-1-sql-foundations/exercises/04-money-types.sql
-- Week 2, Day 4: money as float vs numeric vs integer cents. TEMP table: re-runnable.
\set ON_ERROR_STOP 0
\set VERBOSITY verbose

DROP TABLE IF EXISTS pg_temp.prices;
CREATE TEMP TABLE prices (
  as_float   double precision, -- DEMO: deliberate anti-pattern (float money)
  as_numeric numeric(10, 2),
  as_cents   integer
);

INSERT INTO prices VALUES (0.1, 0.1, 10), (0.2, 0.2, 20);

-- Q1, Q2: add 10c + 20c three ways
SELECT sum(as_float)   AS float_sum,
       sum(as_numeric) AS numeric_sum,
       sum(as_cents)   AS cents_sum,
       sum(as_float) = 0.3 AS float_equals_0_3
FROM prices;

-- Q3: more decimal places than numeric(10, 2) allows
INSERT INTO prices (as_numeric) VALUES (19.999) RETURNING as_numeric;

-- Q4: more digits than numeric(10, 2) allows
INSERT INTO prices (as_numeric) VALUES (123456789.99) RETURNING as_numeric;
