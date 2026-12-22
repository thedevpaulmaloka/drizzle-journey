-- phase-1-sql-foundations/exercises/06-time-types.sql
-- Week 2, Day 4: timestamptz vs timestamp vs date. TEMP table: re-runnable.
\set ON_ERROR_STOP 0
\set VERBOSITY verbose
SET TIME ZONE 'UTC';

DROP TABLE IF EXISTS pg_temp.events;
CREATE TEMP TABLE events (
  label    text NOT NULL,
  at_tz    timestamptz,
  at_plain timestamp -- DEMO: deliberate anti-pattern (no time zone)
);

INSERT INTO events VALUES
  ('no offset', '2026-12-31 22:30',    '2026-12-31 22:30'),
  ('with +02',  '2026-12-31 22:30+02', '2026-12-31 22:30+02');

-- Q1, Q2: seen from a UTC session
SELECT label, at_tz, at_plain FROM events;

-- Q3: the SAME rows, seen from a Johannesburg session
SET TIME ZONE 'Africa/Johannesburg';
SELECT label, at_tz, at_plain FROM events;

-- Q4: which calendar date is the 'no offset' row?
SELECT at_tz::date                      AS date_in_jhb,
       (at_tz AT TIME ZONE 'UTC')::date AS date_in_utc
FROM events WHERE label = 'no offset';
SET TIME ZONE 'UTC';  -- restore the session setting this demo changed

-- Observed (PostgreSQL 18.7, session time zone UTC):
--   'no offset' is read in the SESSION's time zone (UTC here): 22:30+00
--   'with +02' into timestamptz is converted: 20:30+00 (same moment as 22:30 in Johannesburg)
--   'with +02' into timestamp: the offset is SILENTLY DISCARDED, both rows show 22:30
--   SET TIME ZONE changes how timestamptz is displayed, never how timestamp is displayed
--   ::date depends on the session zone: 2027-01-01 in Johannesburg, 2026-12-31 in UTC
-- Rule: store moments as timestamptz, and always send them with an offset (or Z)
