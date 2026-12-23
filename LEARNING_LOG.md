# Learning Log

My daily notes on the Drizzle Track. Written for future me.

---

## 2026-12-09: Week 1, Day 1

**What I did:** Started the Drizzle Track and did the first part of the diagnostic.

**What I learned:**

- In a one-to-many relationship, the foreign key goes on the "many" side.
- NULL means "unknown", not "empty". `phone = NULL` never matches anything, so I need `IS NULL`.
  `phone <> 'x'` silently skips rows where phone is NULL.
- A LEFT JOIN keeps every row from the left table and fills in NULLs where nothing matches.
  Joins return one row per matching pair, so a user with two orders shows up twice.
- Use `numeric` (or integer cents) for money, never floats.

**What surprised me:** I was sure `WHERE phone = NULL` would return the two NULL rows. It returns zero.

**Next:** Finish the diagnostic, then set up Postgres in Docker.

## 2026-12-10: Week 1, Day 2

**What I did:** Warm-up on yesterday's mistakes, then more diagnostic questions and my first real SQL task.

**What I learned:**

- I got the NULL and JOIN questions right today on new data, after getting them wrong yesterday.
- `COUNT(*)` counts every row, but `COUNT(column)` skips NULLs. That's why an author with no books
  gets 0 after a LEFT JOIN instead of 1.
- `GROUP BY` is for one aggregate per group (e.g. books per author). A whole-table `COUNT(*)` works without it.
  Group by the id, not just the name, or two people with the same name get merged.
- `ON DELETE CASCADE` deletes child rows silently. `RESTRICT` blocks the delete, which is usually safer.
- `serial` is only for ids the database generates. A foreign key uses the same type as the key it
  references: `integer` for an integer/serial id, `uuid` for a uuid id.
- A Drizzle schema maps almost line by line onto `CREATE TABLE`.

**What surprised me:** I knew money shouldn't be a float, but I didn't notice `real` in the Drizzle code.
Same rule, different syntax.

**Next:** Gym schema task, then set up Postgres in Docker and create the repo.

## 2026-12-11: Week 1, Day 3

**What I did:** Finished the diagnostic, set up Postgres 18 in Docker, created the
`drizzle-journey` repo, and merged my first PR after a CodeRabbit review.

**What I learned:**

- A many-to-many relationship needs a junction table (my `bookings` table), plus a
  `UNIQUE(member_id, class_id)` so nobody books the same class twice.
- `timestamptz` stores an exact moment in time; plain `timestamp` doesn't know the time zone.
- Docker containers stuck in `Created` turned out to be missing WSL. `hello-world` helped me prove
  it was Docker itself and not my compose file.
- Untracked files show as `??`; ignored files (like `.env`) don't show at all.
- `POSTGRES_PASSWORD` only applies the first time the volume is created.
- Merge commits keep my small commits visible; squashing would hide them.

**What was hard:** The Docker hang. 28 minutes of "Starting" with no error message.

**What I'm proud of:** My first PR passed CodeRabbit with zero actionable comments.

**Next:** Node + TypeScript + Drizzle setup and the first connection from code.

## 2026-12-13: Week 1, Day 4

**What I did:** Warm-up on ON DELETE, time zones, and reviewing a broken Drizzle schema.

**What I learned:**

- `ON DELETE SET NULL` deletes the parent and keeps the children with `NULL`, but only if the FK column
  allows NULL. If it's `NOT NULL`, Postgres rejects the whole delete (`23502`).
- Choose the ON DELETE action by asking: is the child meaningful without its parent?
- A bare `07:00` is a clock reading, not a moment. `timestamptz` stores the exact moment; every reader
  converts it to their own zone.
- Johannesburg is always UTC+2. London is UTC+0 in winter and UTC+1 in summer, so use named zones
  like `Europe/London`, not fixed offsets.
- I found all 6 problems in a Drizzle table, including the missing composite UNIQUE.

**What I'm still unsure about:** Drizzle's exact syntax (`withTimezone`, constraints in the third argument).

**From the PR #2 review:** CodeRabbit flagged 5 lines, and they were all the same mistake: I wrote rules
as "always X" when the truth is "X, unless…".

- `GROUP BY` is only needed for one result per group; `SELECT COUNT(*) FROM books` works without it.
- A foreign key uses the same type as the key it points to, so `uuid` for a `uuid` id.
- `SET NULL` fails with `23502` if the foreign key column is `NOT NULL`.
- Checking that `DATABASE_URL` exists doesn't prove the password inside it is right.

Lesson: when I write a rule down, I'll ask "when is this NOT true?"

## 2026-12-15: Week 1, Day 5

**What I did:** Set up Drizzle on 1.0.0-rc.6, validated env at startup, connected from code over TCP,
and connected a GUI client.

**What I learned:**

- `npm view <pkg> dist-tags` shows the release channels. `latest` was 0.45.4, `rc` was 1.0.0-rc.6.
  I chose the RC, pinned exactly, so I don't have to relearn APIs that 1.0 removes.
- `^8.23.1` allows any 8.x update; an exact version allows none.
- Install scripts are a supply-chain risk. I tested first, then denied esbuild's because tsx worked without it.
- `package.json` is policy, `package-lock.json` is the record. Commit both.
- Node can load `.env` itself with `process.loadEnvFile()`, so I didn't need dotenv.
- Fail fast: check config once at startup, never print the secret in the error.
- Drizzle 1.0's `execute()` can return an array; `Array.isArray` narrows the type.
- `pg_hba.conf` rules are read top-down and the first match wins. My TCP connection matched `scram-sha-256`,
  so the password really was checked.
- SSL can be off only when the connection never leaves the machine.

**What surprised me:** `git diff` showed nothing because the files were still untracked.

**From the PR #3 review:**

- `db:check` passing proves the URL can log in right now. It doesn't prove `DATABASE_URL` matches
  `POSTGRES_PASSWORD`; I'd over-claimed that the drift was "resolved".
- A check must only pass for the right reason. Mine would have printed "Connected" over a Unix socket too,
  so it now fails unless `inet_server_addr()` is non-NULL.
- `connectionTimeoutMillis` bounds opening a connection, not a query that never answers.
- I deferred the query-timeout comment instead of fixing it: the pool is shared, so a global deadline
  is a design decision for Phase 4. Not every review comment has to become a code change, but every
  one needs an answer.
- My markdown table broke when an old row stayed above the header. Check the preview before committing.

## 2026-12-16: Week 1, Day 6 (review day)

**What I did:** Merged PR #4 with a clean review, took my first weekly checkpoint (7/10), and got my
Week 1 Cornell notes.

**What I got right:** GROUP BY, the uuid foreign key, `<>` vs `IS DISTINCT FROM`, the year-end time zone
question, and the bugs in `db:check`.

**What I got wrong:**

- I summed the totals when the query said `COUNT(*)`. COUNT counts rows, SUM adds values.
  After a LEFT JOIN, `COUNT(*)` gives 1 for a customer with no orders, `COUNT(o.id)` gives 0,
  and `SUM(o.total)` gives NULL (use `COALESCE`).
- I used `serial` for foreign keys again, under pressure. Foreign keys are `integer`.
- I said SET NULL keeps the parent. It deletes the parent and unassigns the children.

**Lesson:** Two of my answers contradicted themselves. Before I submit, I'll check that all my
answers can be true at the same time.

## 2026-12-17: Week 2, Day 1 (Phase 1 begins)

**What I did:** Fixed all three of my checkpoint misses on new data, learned keys and identity
in psql, and wrote my first Phase 1 SQL file.

**What I learned:**

- `COALESCE(SUM(x), 0)` turns a NULL sum into 0. It needs the fallback value.
- A composite UNIQUE answers "unique within what?". `UNIQUE (position)` would be unique across every playlist.
- Natural keys (email, ISBN) can change; surrogate ids don't. Use a surrogate primary key plus UNIQUE on the natural key,
  so foreign keys point at something stable.
- `serial` is just integer + a sequence default. One hard-coded id later makes a normal insert fail with 23505.
- `GENERATED ALWAYS AS IDENTITY` refuses hard-coded ids (428C9), so the counter can't fall behind the data.
  Default choice: `bigint` identity.
- Sequences never give numbers back, so gaps in ids are normal.
- Error codes so far: 23502 not null, 23503 foreign key, 23505 unique, 23514 check, 428C9 identity.

**What surprised me:** A rejected row still used up an id number.

## 2026-12-19: Week 2, Day 2

**What I did:** A short evening session: four warm-up questions and a design decision for `playlist_songs`.

**What I got right:** All four warm-up questions, including `pg_hba` and the `^` range, which I only half got
on the checkpoint.

**What I learned:**

- A hard-coded id in a `serial` table is a time bomb: nothing fails until the counter reaches that number,
  maybe months later. GENERATED ALWAYS AS IDENTITY fails straight away with 428C9 (BY DEFAULT would accept the hard-coded id).
- `UNIQUE (email)` is unique across the whole table; `UNIQUE (company_id, employee_number)` is unique within
  each company.
- Two foreign keys on the same table can need different ON DELETE rules. For `playlist_songs`:
  - `playlist_id` → CASCADE, because an entry means nothing once its playlist is gone.
  - `song_id` → RESTRICT, because removing a song must never silently change thousands of users' playlists
    or leave gaps in their positions.
- I needed a refresher on ON DELETE before I could decide. The question to ask is: is the child meaningful
  without this parent?
- Say the "because", not just the rule.

## 2026-12-20: Week 2, Day 3

**What I did:** Made my first live schema change, proved it with a test, and started on data types.

**What I learned:**

- I decided ON DELETE for a comments table without help: `post_id` CASCADE (comments mean nothing without
  the post), `author_id` nullable + SET NULL (comments stay readable as "deleted user").
- To change a foreign key's rule on an existing table, you drop and re-add the constraint. Doing all of it
  in ONE `ALTER TABLE` statement is atomic, so there's never a moment with no foreign key. The data stays.
- Never edit a script that has already run. Add a new one. 01 then 02 is the history.
- RESTRICT raises 23001 (restrict_violation); the default NO ACTION raises 23503. My test caught a wrong
  expected code. That's what tests are for.
- After a cascade, psql says `DELETE 1` even if the cascade removed thousands of child rows.
- SQLSTATE classes: 22 = the value doesn't fit the type, 23 = it breaks a rule, 42 = syntax/schema problem.
- `text` is the default. `varchar(n)` just adds a length check (22001). `char(n)` pads with spaces, and my app
  would receive `"hi   "`.
- `CREATE TEMP TABLE` is perfect for experiments: it disappears when the session ends.

**What tripped me up:** Twice I typed Git Bash commands while I was still inside psql. `$` is Git Bash,
`=#` is psql, `-#` means psql is waiting for the rest of a statement.

## 2026-12-21: Week 2, Day 4

**What I did:** Warm-up 4/4, then data types: money, boolean and time, all as predict-then-run experiments.

**What I learned:**

- Leftover fixtures can make a test pass for the wrong reason, not just fail.
- Error classes map to API responses: 22xxx = bad input shape (400), 23xxx = breaks a rule (409),
  42703 = our own bug (500).
- Splitting DROP and ADD CONSTRAINT can let a bad row in, then make the ADD fail, leaving no foreign key.
- Money: floats drift (0.30000000000000004). numeric(10,2) silently ROUNDS 19.999 to 20.00, but rejects
  123456789.99 (22003). Max is 99,999,999.99. Drizzle returns numeric as a string on purpose.
- Boolean: a NULL flag falls out of both WHERE flag and WHERE NOT flag, so active + inactive ≠ total.
  Flags should be NOT NULL with a deliberate default.
- Time: a value without an offset going into a timestamptz column is read in the session's time zone; a timestamp column keeps the date and time exactly as typed. A `timestamp` column
  silently throws away an offset. The same moment can be 2026-12-31 in UTC and 2027-01-01 in Johannesburg.
  Always send timestamps with an offset.

**What I got wrong:** I converted Johannesburg → UTC the wrong way (going to UTC from UTC+2, you subtract),
and swapped which zone gives which date.

**From the PR #6 review:**

- TEMP tables last until the psql session ends, not until the script ends. Running an experiment twice in one
  session appended rows, and the money sum became 20.60 instead of 0.30. Fix: `DROP TABLE IF EXISTS pg_temp.x`
  first. `pg_temp` means it can only ever drop my session's temp table. I proved it with `cat file file | psql`.
- `GENERATED BY DEFAULT AS IDENTITY` accepts a hard-coded id. Only `GENERATED ALWAYS` raises 428C9.
- A timestamp column stores and displays what I typed, whatever the session time zone. But when a timestamp is compared with a timestamptz, Postgres converts it using the session zone, so the same comparison can give different results in different sessions.
- Three findings came from my own `.coderabbit.yaml` rules firing on deliberate demos (a float money column,
  a `timestamp` column). I declined them with reasons and will teach the reviewer instead of weakening the demos.
- If a cascade deletes rows and I later revert the schema change, those rows don't come back.
- CodeRabbit's free plan ran out of reviews for the hour. I didn't merge unreviewed fixes to beat midnight.

## 2026-12-22: Week 2, Day 5

**What I did:** Warm-up, merged PR #6 after a second review round, and opened and merged PR #7, which taught
CodeRabbit about my deliberate demos.

**What I got right:** Both time-zone conversions, including the date rollover (yesterday I got the direction
wrong). Going to UTC from Johannesburg, subtract 2 hours; coming back, add 2.

**What I learned:**

- `DROP TABLE IF EXISTS prices` without `pg_temp.` could drop a REAL table if no temp one exists yet.
  Always say exactly what you mean to drop.
- When a review's second round only finds low-value edge cases outside the change's purpose, answer
  them with reasons and ship. Every comment still gets a reply.
- Instead of arguing with the same false positive every PR, teach the reviewer: label the line
  (`-- DEMO: deliberate anti-pattern`) and add a narrow path instruction. It worked on PR #7.
- `sed` that matches nothing changes nothing, silently. I said "2 lines" when grep showed 1. Count the output.
- `cat -A` shows hidden characters: `$` = end of line, `^M` = Windows line ending.
- Comparing a `timestamp` with a `timestamptz` converts using the session time zone.
- A script that changes a session setting should put it back.

## 2026-12-23: Week 2, Day 6 (review day)

**What I did:** Week 2 checkpoint (7/10), a remediation query, and my Week 2 Cornell notes.

**What I got right:** All the design questions: ON DELETE for orders and order items with reasons and
matching nullability, error codes mapped to API responses, nullable boolean counts, and serial vs
identity modes.

**What I got wrong:** Six answers were only partly right, and the reason was the same each time: I
answered part of the question.

- I wrote two queries when it asked for one, and forgot GROUP BY and COALESCE.
- I fixed four bugs in the enrollments table but kept `UNIQUE (course_id)`, which allows only one
  student per course.
- RESTRICT raises 23001; the default NO ACTION raises 23503.
- `numeric(6,2)` rounds `1234.567` to `1234.57`: it rounds at the third decimal.
- A `timestamp` column throws the `+02` away, and `::date` returns only a date.
- The TEMP-table fix is `DROP TABLE IF EXISTS pg_temp.scores;` BEFORE `CREATE`.

**Lesson:** Before I submit, reread the question and tick off everything it asks for.
In my remediation query I copied `GROUP BY t.id` from the last query when the alias was `a`.
