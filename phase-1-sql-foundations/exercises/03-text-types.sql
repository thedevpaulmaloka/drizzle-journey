-- phase-1-sql-foundations/exercises/03-text-types.sql
-- Week 2, Day 3: text vs varchar(n) vs char(n). Uses a TEMP table: re-runnable,
-- disappears when the session ends.
\set ON_ERROR_STOP 0
\set VERBOSITY verbose

DROP TABLE IF EXISTS pg_temp.text_types;
CREATE TEMP TABLE text_types (
  a text,
  b varchar(5),
  c char(5)
);

INSERT INTO text_types VALUES ('hello world', 'hi', 'hi');
-- expected: ok

INSERT INTO text_types VALUES ('ok', 'hello world', 'ok');
-- expected: error, 'hello world' is longer than varchar(5)

SELECT a, b, c, length(c) AS c_length, c = 'hi' AS c_equals_hi
FROM text_types;
