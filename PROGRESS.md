# PROGRESS.md: Drizzle Track

## Current position

- **Phase:** 1 (SQL and Relational Foundations), started
- **Week:** 2
- **Day:** 1 complete (warm-up 3/3 on the checkpoint misses; keys and identity; first Phase 1 SQL file)
- **Status:** Phase 0 ✅ · PR #1–#4 merged ✅ · PR #5 `feat/phase-1-keys-and-identity` open (3 Minor CodeRabbit comments, being fixed)
- **Study notes:** [Week 1 Cornell notes](https://claude.ai/artifact/De2dXyG5jMbb4ZtaMnv5d9)

## Environment

| Item               | Version / status                                                                                                                                                 |
| ------------------ | ---------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| OS / shell         | Windows, Git Bash, VS Code                                                                                                                                       |
| Node.js            | v26.14.0 (npm 11.21.3; npm 12 available, deferred)                                                                                                               |
| Docker Desktop     | 4.101.0, Engine 29.10.1, WSL 2 backend (WSL 3.0.5)                                                                                                               |
| Docker Compose     | v5.8.1                                                                                                                                                           |
| PostgreSQL         | 18.7 (`postgres:18`), container `drizzle-journey-db`, `127.0.0.1:5432`, volume `drizzle-journey_pgdata`; SSL off (loopback only); `sandbox` schema for exercises |
| drizzle-orm        | **1.0.0-rc.6 (pinned exactly)** — `latest` tag is still 0.45.4; upgrades only via a dedicated PR after reading the changelog                                     |
| drizzle-kit        | **1.0.0-rc.6 (pinned exactly)** — `latest` tag 0.31.11                                                                                                           |
| pg (node-postgres) | ^8.23.1; pool `connectionTimeoutMillis: 5000`; no query timeout yet (deferred to Phase 4)                                                                        |
| TypeScript         | 7.0.2 (`noEmit`, strict, `nodenext`, `noUncheckedIndexedAccess`)                                                                                                 |
| tsx                | ^4.23.16 (esbuild postinstall denied via `allowScripts`; not needed)                                                                                             |
| Env loading        | Node built-in `process.loadEnvFile()` (no dotenv)                                                                                                                |
| GUI client         | VS Code "PostgreSQL" extension (Microsoft), SSL mode disabled                                                                                                    |
| GitHub CLI (`gh`)  | not installed (using the browser)                                                                                                                                |
| Repo               | github.com/thedevpaulmaloka/drizzle-journey (public; secret scanning + push protection on)                                                                       |
| CodeRabbit         | Free plan (rate-limited: 10 reviews/hour); `.coderabbit.yaml` V2, profile `chill`                                                                                |

## Diagnostic results (complete, Days 1–3)

| #   | Topic                      | Result                                                             |
| --- | -------------------------- | ------------------------------------------------------------------ |
| 1a  | 1:many, where the FK goes  | ✅                                                                 |
| 1b  | 1NF / list of IDs in a row | ❌ → ✅                                                            |
| 2   | Money type                 | ✅                                                                 |
| 3   | NULL semantics             | ❌ → ✅                                                            |
| 4   | INNER vs LEFT JOIN         | ❌ → ✅                                                            |
| 5   | GROUP BY with zero counts  | 🟡 → ✅                                                            |
| 6   | FK `ON DELETE` actions     | ❌ → 🟡 → ✅ → 🟡 (W1 checkpoint) → ✅ (W2 D1, consistent answers) |
| 7   | Drizzle schema → SQL       | ❌ → ✅ for spotting problems                                      |
| T1  | INNER JOIN + ORDER BY      | ✅                                                                 |
| T2  | Gym schema (many-to-many)  | ✅ structure / 🟡 constraints → ✅ (W2 D1 playlist_songs)          |
| T3  | Fix a Drizzle query        | Skipped                                                            |

## Weekly checkpoints

| Week      | Score      | Correct                                                                                              | Partly                                               | Wrong                  |
| --------- | ---------- | ---------------------------------------------------------------------------------------------------- | ---------------------------------------------------- | ---------------------- |
| 1 (Day 6) | **7 / 10** | GROUP BY when needed; uuid FK type; `<>` vs `IS DISTINCT FROM`; year-end time zones; `db:check` bugs | Junction table; `^` range; `pg_hba` reason; SET NULL | LEFT JOIN + `COUNT(*)` |

W2 D1 follow-up: all three misses (COUNT/SUM after LEFT JOIN, junction table, SET NULL) answered correctly on new data.

## Starting-level summary

- **Level:** solid Entry → early Junior on SQL basics. Standard Phase 1 pace.
- **Strengths:** fixes misconceptions within 1–2 days on new data; transfers patterns; clean SQL; reasons from evidence; reads Postgres errors and codes.
- **Gaps:** precise cause-and-effect in explanations (teach-back reversed the Lena example); scope of UNIQUE (first tried `UNIQUE (position)`); normalization beyond 1NF; Drizzle query API (not started).

## Topics completed

- Phase 0: Docker + Postgres via compose; psql basics; git hygiene; staging area; untracked vs ignored; branch → PR → CodeRabbit → reply → merge commit
- Infra debugging: containers stuck in `Created` → missing WSL → WSL 2 backend
- Day 4: ON DELETE semantics; time-zone foundations; Drizzle schema review (6/6); PR #2 review lessons
- Day 5: npm dist-tags, pinning, lockfile, install scripts; strict tsconfig; fail-fast env; Drizzle Pool client; `execute()` union narrowing; TCP vs socket; `pg_hba`; `drizzle.config.ts`; SSL on loopback
- Day 6: weekly checkpoint 7/10; `SUM` of only NULLs is NULL; Week 1 Cornell notes
- **W2 D1 (keys and identity):** `COALESCE(x, fallback)`; naming junction tables (real-world noun, else `owner_child`; link with its own data = an entity); composite UNIQUE scopes uniqueness ("unique within what?"); natural vs surrogate keys (surrogate PK + UNIQUE natural key; FKs point at the stable id); plain `integer PRIMARY KEY` has no generator (`23502`); `serial` = integer + sequence default, bypassable → later collision (`23505`) when a hard-coded id equals a value the sequence will hand out; sequences never give numbers back, gaps are normal (failed inserts can use up numbers); `GENERATED ALWAYS AS IDENTITY` refuses hard-coded ids (`428C9`, `OVERRIDING SYSTEM VALUE` for deliberate imports); `bigint` identity as default; `uuid` for public/unguessable or client-generated ids (`uuidv7()` in PG 18); Drizzle `bigint({ mode: 'number' }).primaryKey().generatedAlwaysAsIdentity()`; CHECK violation `23514`; auto-generated constraint names identify which rule failed; `psql -v ON_ERROR_STOP=1` with `docker compose exec -T` and `<`; sandbox schema + `search_path`

## Weak areas to revisit

- Explaining cause and effect precisely (which insert was blocked, and why that protected the next one)
- Scope of UNIQUE: unique _within what_?
- Consistency pass before submitting answers (improved on W2 D1)
- Markdown tables: replace whole files cleanly and check the Preview (PROGRESS.md table broke again in PR #5)
- `pg_hba`: `address` is where the client connects _from_ as Postgres sees it inside the container
- `^` ranges: below the next major version
- Drizzle API spelling: `.notNull()`, `timestamp(..., { withTimezone: true })`, `numeric(..., { precision, scale })`, `.generatedAlwaysAsIdentity()`

## Spaced-repetition queue

| Due                | Item                                                                                                                                                                                                                              |
| ------------------ | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| W2 D2              | `serial`: after one normal insert (id 1), someone hard-codes id 2. What happens to the next normal insert, and why (`23505`)? Why would a hard-coded id of 100 _not_ cause a failure until much later? Compare identity (`428C9`) |
| W2 D2              | Unique _within what_? Pick the right composite UNIQUE for a scenario                                                                                                                                                              |
| W2 D2              | `pg_hba`: which rule applies to a TCP connection from Windows, and why not the `127.0.0.1` rule?                                                                                                                                  |
| W2 D2              | `^8.23.1`: highest version it allows                                                                                                                                                                                              |
| W2 D3              | Natural vs surrogate key: why FKs point at the surrogate                                                                                                                                                                          |
| W2 D3              | Why `db:check` passing doesn't prove `DATABASE_URL` matches `POSTGRES_PASSWORD`                                                                                                                                                   |
| W2 D3              | Connection timeout vs query timeout                                                                                                                                                                                               |
| W2 D4              | Error codes: 23502, 23503, 23505, 23514, 428C9 — what each means                                                                                                                                                                  |
| W2 D4              | `timestamptz` conversion incl. date rollover                                                                                                                                                                                      |
| W2 D5              | INNER vs LEFT JOIN row counts; 1NF in one sentence                                                                                                                                                                                |
| W2 D6 (checkpoint) | COUNT(\*) vs COUNT(col) vs SUM after LEFT JOIN (passed W2 D1)                                                                                                                                                                     |
| W2 D6 (checkpoint) | Junction table from scratch (passed W2 D1)                                                                                                                                                                                        |
| W2 D6 (checkpoint) | SET NULL parent/children/fail case (passed W2 D1)                                                                                                                                                                                 |

## Open PRs and pending CodeRabbit feedback

- PR #1–#4: merged (latest `97bd9c1`). Carry-overs: digest pinning for CI/prod later; query timeout deferred to Phase 4 (shared pool)
- PR #5 `feat/phase-1-keys-and-identity`: open. 3 Minor comments accepted: create `sandbox` schema before `search_path`; capture fixture ids with `RETURNING … \gset` so the exercise is re-runnable; make the serial-collision review question precise. Also fixing a broken table in PROGRESS.md. Open design question for W2 D2: `ON DELETE` for `playlist_songs` (CASCADE vs RESTRICT)
- Credential drift: keeping `DATABASE_URL` in sync with the volume's credentials is a manual step (`ALTER ROLE`, update URL, rerun `db:check`)

## Senior competency matrix

| Area                          | Level  | Evidence                                                                                                                                                                                            |
| ----------------------------- | ------ | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| SQL fluency                   | Junior | W2 D1: all three checkpoint misses fixed on new data; reads and predicts error codes (23502, 23505, 23514, 428C9)                                                                                   |
| Data modeling                 | Junior | playlist_songs: identity PK, matching bigint FKs, two scoped composite UNIQUEs, CHECK, timestamptz                                                                                                  |
| Drizzle mastery               | Entry  | 1.0 RC setup; identity column syntax seen. Query API not started                                                                                                                                    |
| Migrations and deployment     | Entry  | `drizzle.config.ts`; knows migrations are committed and run by CI; `ON_ERROR_STOP` habit; re-runnable scripts (PR #5 review)                                                                        |
| Performance                   | Entry  | n/a                                                                                                                                                                                                 |
| Security                      | Junior | `.env` ignored and verified; loopback bind; noreply email; push protection; least-privilege CodeRabbit; denied unneeded install script; secrets never printed; `pg_hba` + SSL-on-loopback reasoning |
| Testing                       | Entry  | W2 D1: proved constraints by trying to break them                                                                                                                                                   |
| Code review and communication | Junior | PR #2–#5; commit bodies explain decisions                                                                                                                                                           |
| Mentoring                     | Entry  | n/a                                                                                                                                                                                                 |

## Next session plan (Week 2, Day 2)

1. **PR #5:** confirm CodeRabbit re-review → merge (merge commit) if not done
2. **Warm-up:** W2 D2 review items (serial vs identity collision, UNIQUE scope, pg_hba, `^` range)
3. **Design decision:** `ON DELETE` for `playlist_songs` foreign keys (CASCADE vs RESTRICT), as a small follow-up PR
4. **Concept: data types in depth** — `text` vs `varchar(n)` (and why Postgres treats them nearly the same), `numeric` vs integer cents, `boolean`, `date` vs `timestamptz`, `uuid`; choosing types from meaning; SQL first, then Drizzle
5. **Practice + build:** `phase-1-sql-foundations/sql/02-*.sql`
6. PRs: mentor writes commit messages and PR title + description (Conventional Commits; template What / Why / How / Migration impact / What I learned / Questions for reviewers)
7. **Week 2 end (Day 6):** weekly checkpoint + Week 2 Cornell study notes (mentor writes them)
