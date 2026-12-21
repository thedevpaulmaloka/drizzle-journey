# PROGRESS.md: Drizzle Track

## Current position

- **Phase:** 1 (SQL and Relational Foundations)
- **Week:** 2
- **Day:** 4 complete (warm-up 4/4; data types part 2: money, boolean, time types; PR #6 opened)
- **Status:** Phase 0 ✅ · PR #1–#5 merged ✅ · **PR #6 `feat/phase-1-on-delete-and-types` open** — handle CodeRabbit feedback at the start of W2 D5
- **Study notes:** [Week 1 Cornell notes](https://claude.ai/artifact/De2dXyG5jMbb4ZtaMnv5d9) (section 5 corrected on W2 D3: RESTRICT raises `23001`, NO ACTION raises `23503`)

## Environment

| Item               | Version / status                                                                                                                                                                                                                                                                               |
| ------------------ | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| OS / shell         | Windows, Git Bash, VS Code                                                                                                                                                                                                                                                                     |
| Node.js            | v26.14.0 (npm 11.21.3; npm 12 available, deferred)                                                                                                                                                                                                                                             |
| Docker Desktop     | 4.101.0, Engine 29.10.1, WSL 2 backend (WSL 3.0.5)                                                                                                                                                                                                                                             |
| Docker Compose     | v5.8.1                                                                                                                                                                                                                                                                                         |
| PostgreSQL         | 18.7 (`postgres:18`), container `drizzle-journey-db`, `127.0.0.1:5432`, volume `drizzle-journey_pgdata`; SSL off (loopback only); session time zone UTC; `sandbox` schema for exercises (playlists tables with CASCADE/RESTRICT FKs; scratch tables `plain_ids`, `serial_ids`, `identity_ids`) |
| drizzle-orm        | **1.0.0-rc.6 (pinned exactly)** — `latest` tag is still 0.45.4; upgrades only via a dedicated PR after reading the changelog                                                                                                                                                                   |
| drizzle-kit        | **1.0.0-rc.6 (pinned exactly)** — `latest` tag 0.31.11                                                                                                                                                                                                                                         |
| pg (node-postgres) | ^8.23.1; pool `connectionTimeoutMillis: 5000`; no query timeout yet (deferred to Phase 4)                                                                                                                                                                                                      |
| TypeScript         | 7.0.2 (`noEmit`, strict, `nodenext`, `noUncheckedIndexedAccess`)                                                                                                                                                                                                                               |
| tsx                | ^4.23.16 (esbuild postinstall denied via `allowScripts`; not needed)                                                                                                                                                                                                                           |
| Env loading        | Node built-in `process.loadEnvFile()` (no dotenv)                                                                                                                                                                                                                                              |
| GUI client         | VS Code "PostgreSQL" extension (Microsoft), SSL mode disabled                                                                                                                                                                                                                                  |
| GitHub CLI (`gh`)  | not installed (using the browser)                                                                                                                                                                                                                                                              |
| Repo               | github.com/thedevpaulmaloka/drizzle-journey (public; secret scanning + push protection on)                                                                                                                                                                                                     |
| CodeRabbit         | Free plan (rate-limited: 10 reviews/hour); `.coderabbit.yaml` V2, profile `chill`                                                                                                                                                                                                              |

## Diagnostic results (complete, Days 1–3)

| #   | Topic                      | Result                                                                                  |
| --- | -------------------------- | --------------------------------------------------------------------------------------- |
| 1a  | 1:many, where the FK goes  | ✅                                                                                      |
| 1b  | 1NF / list of IDs in a row | ❌ → ✅                                                                                 |
| 2   | Money type                 | ✅ (W2 D4: saw float drift, numeric rounding and overflow first-hand)                   |
| 3   | NULL semantics             | ❌ → ✅                                                                                 |
| 4   | INNER vs LEFT JOIN         | ❌ → ✅                                                                                 |
| 5   | GROUP BY with zero counts  | 🟡 → ✅                                                                                 |
| 6   | FK `ON DELETE` actions     | ❌ → 🟡 → ✅ → 🟡 (W1 checkpoint) → ✅ (W2 D1) → refresher (W2 D2) → ✅ unaided (W2 D3) |
| 7   | Drizzle schema → SQL       | ❌ → ✅ for spotting problems                                                           |
| T1  | INNER JOIN + ORDER BY      | ✅                                                                                      |
| T2  | Gym schema (many-to-many)  | ✅ structure / 🟡 constraints → ✅ (W2 D1 playlist_songs)                               |
| T3  | Fix a Drizzle query        | Skipped                                                                                 |

## Weekly checkpoints

| Week      | Score      | Correct                                                                                              | Partly                                               | Wrong                  |
| --------- | ---------- | ---------------------------------------------------------------------------------------------------- | ---------------------------------------------------- | ---------------------- |
| 1 (Day 6) | **7 / 10** | GROUP BY when needed; uuid FK type; `<>` vs `IS DISTINCT FROM`; year-end time zones; `db:check` bugs | Junction table; `^` range; `pg_hba` reason; SET NULL | LEFT JOIN + `COUNT(*)` |

W2 D1–D2: every checkpoint miss and partial answered correctly on new data.

## Starting-level summary

- **Level:** early Junior on SQL basics. Standard Phase 1 pace.
- **Strengths:** fixes misconceptions within 1–2 days on new data; transfers patterns; clean SQL; reasons from evidence; reads Postgres errors and codes by class; per-FK ON DELETE decisions with a "because"; good design instincts (NOT NULL DEFAULT for flags).
- **Gaps:** UTC ↔ local conversion direction under pressure (W2 D4 Q1 and Q4 swapped); knowing which prompt they're at (Git Bash vs psql); normalization beyond 1NF; Drizzle query API (not started).

## Topics completed

- Phase 0: Docker + Postgres via compose; psql basics; git hygiene; staging area; untracked vs ignored; branch → PR → CodeRabbit → reply → merge commit
- Infra debugging: containers stuck in `Created` → missing WSL → WSL 2 backend
- Day 4: ON DELETE semantics; time-zone foundations; Drizzle schema review (6/6); PR #2 review lessons
- Day 5: npm dist-tags, pinning, lockfile, install scripts; strict tsconfig; fail-fast env; Drizzle Pool client; `execute()` union narrowing; TCP vs socket; `pg_hba`; `drizzle.config.ts`; SSL on loopback
- Day 6: weekly checkpoint 7/10; `SUM` of only NULLs is NULL; Week 1 Cornell notes
- **W2 D1 (keys and identity):** natural vs surrogate keys; `serial` vs identity (`23505` vs `428C9`); sequences never give numbers back; `bigint` identity default; `uuid`; CHECK `23514`; constraint names; `ON_ERROR_STOP`; sandbox + `search_path`
- **W2 D1 review lessons (PR #5):** create the schema first; scripts work from nothing; `RETURNING` + `\gset` fixtures; `ON_ERROR_STOP 0` for expected errors; `VERBOSITY verbose`; `IF NOT EXISTS` hides drift
- **W2 D2:** serial hard-coded id = time bomb; UNIQUE scope; ON DELETE refresher; `playlist_songs` design (CASCADE / RESTRICT)
- **W2 D3:** per-FK ON DELETE + nullability (comments table); first live schema change with one atomic `ALTER TABLE`; never edit an applied script; RESTRICT `23001` vs NO ACTION `23503`; cascade children not counted in `DELETE n`; SQLSTATE classes; `text` / `varchar(n)` (`22001`) / `char(n)` padding; TEMP tables; psql prompts
- **W2 D4:** leftover fixtures can make a test pass _or_ fail for the wrong reason; error codes by class and how an API treats them (`22xxx` bad shape → 400, `23xxx` rule → 409, `42703` = our bug → 500); a split DROP/ADD can let a bad row in and then fail the ADD, leaving no FK; editing an applied script makes the file lie and databases drift; **money**: float sum `0.30000000000000004`, `numeric(10,2)` silently **rounds** extra decimals (19.999 → 20.00) but rejects too many integer digits (`22003`, max 99,999,999.99), node-postgres/Drizzle return `numeric` as a string; **boolean**: NULL falls out of both `WHERE flag` and `WHERE NOT flag` (active + inactive ≠ total), `IS NOT TRUE` includes NULL, `'yes'`/`'0'` accepted, `'maybe'` → `22P02`, flags should be `NOT NULL DEFAULT …` (Drizzle `.notNull()` keeps NULL out of the TS type); **time**: a value without an offset going into a timestamptz column is read in the session's time zone; a timestamp column keeps the date and time exactly as typed; `timestamp` **silently discards** an explicit offset; `timestamptz` display changes with `SET TIME ZONE`, `timestamp` never does; `::date` of a `timestamptz` depends on the session zone (`2027-01-01` in Johannesburg vs `2026-12-31` in UTC for the same moment); `>>` appends vs `>` overwrites

## Weak areas to revisit

- UTC ↔ local direction: UTC = local − offset for a zone ahead of UTC (W2 D4 Q1 answered the wrong way)
- `::date` depends on the session time zone (W2 D4 Q4 columns swapped)
- Knowing where you are: `$` vs `=#` vs `-#` before typing
- Claims that match the change — over-claims 6 across PRs #2, #3, #5
- Markdown tables: Ctrl+A → paste whole files, then check the Preview (broke in PR #3 and PR #5)
- Drizzle API spelling: `.notNull()`, `timestamp(..., { withTimezone: true })`, `numeric(..., { precision, scale })`, `.generatedAlwaysAsIdentity()`

## Spaced-repetition queue

| Due                | Item                                                                                                |
| ------------------ | --------------------------------------------------------------------------------------------------- |
| W2 D5              | Convert 22:30 Johannesburg → UTC, and 22:30 UTC → Johannesburg; which date does each `::date` give? |
| W2 D5              | What happens to `'… 22:30+02'` inserted into a `timestamp` column?                                  |
| W2 D5              | Why must the app always send timestamps with an offset (or `Z`)?                                    |
| W2 D5              | `numeric(10,2)`: what happens to 19.999, and to 123456789.99?                                       |
| W2 D5              | `DELETE 1` after a cascade: how many rows really went, and how do you find out?                     |
| W2 D5              | `text` vs `varchar(n)` vs `char(n)`                                                                 |
| W2 D6 (checkpoint) | COUNT(\*) vs COUNT(col) vs SUM after LEFT JOIN                                                      |
| W2 D6 (checkpoint) | Junction table from scratch; SET NULL parent/children/fail case                                     |
| W2 D6 (checkpoint) | serial vs identity; unique within what?; ON DELETE per FK with "because"                            |
| W2 D6 (checkpoint) | Error codes by class (passed W2 D4)                                                                 |
| W2 D6 (checkpoint) | Nullable boolean: active + inactive vs total (W2 D4)                                                |
| W3 D1              | `pg_hba` rule matching; `^` range ceiling                                                           |
| W3 D1              | Surrogate key + UNIQUE natural key; `IF NOT EXISTS` drift; `RETURNING` fixtures (passed W2 D4)      |
| W3 D1              | Atomic `ALTER TABLE`; don't edit applied scripts (passed W2 D4)                                     |

## Open PRs and pending CodeRabbit feedback

- PR #1–#5: merged (latest `c720f37`). Carry-overs: digest pinning for CI/prod later; query timeout deferred to Phase 4 (shared pool)
- **PR #6 `feat/phase-1-on-delete-and-types`: open.** Contains: ON DELETE change (`sql/02`) + test (`exercises/02`), text types (`exercises/03`), money (`exercises/04`), boolean (`exercises/05`), time types (`exercises/06`), REVIEW_INSIGHTS / PROGRESS / LEARNING_LOG updates. Handle CodeRabbit feedback at the start of W2 D5
- Not yet covered (moved to W2 D5): `uuid` vs identity in practice; Drizzle mapping of each type checked with `npm run typecheck`
- Plan change (W2 D3): `01-playlists.sql` is not edited; the applied-scripts history is 01 then 02
- Credential drift: keeping `DATABASE_URL` in sync with the volume's credentials is a manual step (`ALTER ROLE`, update URL, rerun `db:check`)

## Senior competency matrix

| Area                          | Level  | Evidence                                                                                                                      |
| ----------------------------- | ------ | ----------------------------------------------------------------------------------------------------------------------------- |
| SQL fluency                   | Junior | W2 D1–D4: checkpoint misses fixed; predicted constraint and data errors with codes and classes                                |
| Data modeling                 | Junior | Per-FK ON DELETE + nullability; type choices from meaning (money, flags, time)                                                |
| Drizzle mastery               | Entry  | 1.0 RC setup; identity and boolean column syntax seen. Query API not started                                                  |
| Migrations and deployment     | Junior | Atomic `ALTER TABLE`; never edit an applied script; knows the split DROP/ADD failure mode                                     |
| Performance                   | Entry  | n/a                                                                                                                           |
| Security                      | Junior | `.env` ignored and verified; loopback bind; noreply email; push protection; least-privilege CodeRabbit; secrets never printed |
| Testing                       | Junior | Behaviour tests with before/after evidence; experiments record observed outcomes in the file                                  |
| Code review and communication | Junior | PR #2–#6; commit bodies with "because"; maps error classes to API responses                                                   |
| Mentoring                     | Entry  | n/a                                                                                                                           |

## Next session plan (Week 2, Day 5)

1. **PR #6:** handle CodeRabbit feedback → reply → merge (merge commit)
2. **Warm-up:** W2 D5 items (time-zone direction and `::date`, `timestamp` dropping offsets, `numeric` rounding)
3. **`uuid` vs identity** in practice (`gen_random_uuid()`, `uuidv7()`), then the **Drizzle mapping** of every type from this week, checked with `npm run typecheck` (inferred types: `numeric` → string, nullable vs `.notNull()`)
4. **Normalization (2NF, 3NF)** introduction if time allows
5. PRs: mentor writes commit messages and PR title + description (Conventional Commits; template What / Why / How / Migration impact / What I learned / Questions for reviewers)
6. **Week 2 end (Day 6):** weekly checkpoint + Week 2 Cornell study notes (mentor writes them)
