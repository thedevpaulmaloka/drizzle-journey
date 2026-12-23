# PROGRESS.md: Drizzle Track

## Current position

- **Phase:** 1 (SQL and Relational Foundations)
- **Week:** 2 complete → next session is **Week 3, Day 1**
- **Day:** 6 complete (light review day: weekly checkpoint 7/10; remediation; Week 2 Cornell notes; docs PR #8)
- **Status:** Phase 0 ✅ · PR #1–#7 merged ✅ (latest `416a337`) · PR #8 `docs/week-2-wrap-up` open (1 Minor comment fixed)
- **Study notes:** [Week 1 Cornell notes](https://claude.ai/artifact/De2dXyG5jMbb4ZtaMnv5d9) · [Week 2 Cornell notes](https://claude.ai/artifact/5hdfWMfcbtENcd824TqbQy)

## Environment

| Item               | Version / status                                                                                                                                                                                                                                                                                                      |
| ------------------ | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| OS / shell         | Windows, Git Bash, VS Code                                                                                                                                                                                                                                                                                            |
| Node.js            | v26.14.0 (npm 11.21.3; npm 12 available, deferred)                                                                                                                                                                                                                                                                    |
| Docker Desktop     | 4.101.0, Engine 29.10.1, WSL 2 backend (WSL 3.0.5)                                                                                                                                                                                                                                                                    |
| Docker Compose     | v5.8.1                                                                                                                                                                                                                                                                                                                |
| PostgreSQL         | 18.7 (`postgres:18`), container `drizzle-journey-db`, `127.0.0.1:5432`, volume `drizzle-journey_pgdata`; SSL off (loopback only); session time zone UTC; `sandbox` schema for exercises (playlists tables with CASCADE/RESTRICT FKs; scratch tables `plain_ids`, `serial_ids`, `identity_ids`)                        |
| drizzle-orm        | **1.0.0-rc.6 (pinned exactly)** — `latest` tag is still 0.45.4; upgrades only via a dedicated PR after reading the changelog                                                                                                                                                                                          |
| drizzle-kit        | **1.0.0-rc.6 (pinned exactly)** — `latest` tag 0.31.11                                                                                                                                                                                                                                                                |
| pg (node-postgres) | ^8.23.1; pool `connectionTimeoutMillis: 5000`; no query timeout yet (deferred to Phase 4)                                                                                                                                                                                                                             |
| TypeScript         | 7.0.2 (`noEmit`, strict, `nodenext`, `noUncheckedIndexedAccess`)                                                                                                                                                                                                                                                      |
| tsx                | ^4.23.16 (esbuild postinstall denied via `allowScripts`; not needed)                                                                                                                                                                                                                                                  |
| Env loading        | Node built-in `process.loadEnvFile()` (no dotenv)                                                                                                                                                                                                                                                                     |
| GUI client         | VS Code "PostgreSQL" extension (Microsoft), SSL mode disabled                                                                                                                                                                                                                                                         |
| GitHub CLI (`gh`)  | not installed (using the browser)                                                                                                                                                                                                                                                                                     |
| Repo               | github.com/thedevpaulmaloka/drizzle-journey (public; secret scanning + push protection on)                                                                                                                                                                                                                            |
| CodeRabbit         | Free plan (rate-limited per hour; `@coderabbitai review` to trigger); `.coderabbit.yaml` V2, profile `chill`; path instructions for `**/*.sql`, `phase-*/exercises/**` (labelled `-- DEMO:` lines exempt; still flag wrong expectations, wrong-reason checks, non-repeatable results), `compose.yaml`, `.env.example` |

## Diagnostic results (complete, Days 1–3)

| #   | Topic                      | Result                                                                 |
| --- | -------------------------- | ---------------------------------------------------------------------- |
| 1a  | 1:many, where the FK goes  | ✅                                                                     |
| 1b  | 1NF / list of IDs in a row | ❌ → ✅                                                                |
| 2   | Money type                 | ✅                                                                     |
| 3   | NULL semantics             | ❌ → ✅                                                                |
| 4   | INNER vs LEFT JOIN         | ❌ → ✅                                                                |
| 5   | GROUP BY with zero counts  | 🟡 → ✅                                                                |
| 6   | FK `ON DELETE` actions     | ❌ → 🟡 → ✅ → 🟡 (W1 checkpoint) → ✅ (W2 D1–D3; W2 checkpoint Q8 ✅) |
| 7   | Drizzle schema → SQL       | ❌ → ✅ for spotting problems                                          |
| T1  | INNER JOIN + ORDER BY      | ✅                                                                     |
| T2  | Gym schema (many-to-many)  | ✅ structure / 🟡 constraints → ✅ (W2 D1 playlist_songs)              |
| T3  | Fix a Drizzle query        | Skipped                                                                |

## Weekly checkpoints

| Week      | Score      | Correct                                                                                                                         | Partly                                                                                                                                                                                                                                                            | Wrong                  |
| --------- | ---------- | ------------------------------------------------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------- |
| 1 (Day 6) | **7 / 10** | GROUP BY when needed; uuid FK type; `<>` vs `IS DISTINCT FROM`; year-end time zones; `db:check` bugs                            | Junction table; `^` range; `pg_hba` reason; SET NULL                                                                                                                                                                                                              | LEFT JOIN + `COUNT(*)` |
| 2 (Day 6) | **7 / 10** | Nullable boolean counts; ON DELETE design (orders, with "because" + nullability); error codes → API; `serial` vs identity modes | LEFT JOIN + COUNT + SUM (two queries, no GROUP BY, no COALESCE); junction bugs (kept `UNIQUE (course_id)`); live FK change (23001 vs 23503 unknown); `timestamp` input + `::date`; `numeric(6,2)` rounding position; TEMP fix (`DROP … pg_temp.` before `CREATE`) | —                      |

**W2 pattern:** every partial answered only part of the question. Habit: reread the question and tick off each thing it asks for. Remediation (same day): authors query nearly right — wrong `GROUP BY` alias (`t` vs `a`) and unnamed `COALESCE` column (copy-over slips).

## Starting-level summary

- **Level:** early Junior on SQL basics. Standard Phase 1 pace.
- **Strengths:** design decisions with reasons (W2 checkpoint design questions all ✅); fixes misconceptions within 1–2 days on new data; reads Postgres errors and codes by class; triages review comments, knows when to stop iterating, tunes the reviewer.
- **Gaps:** answering every part of a question; copy-over slips between similar queries; numeric rounding position; `timestamp` dropping offsets; `23001` vs `23503`; normalization beyond 1NF; Drizzle query API (not started).

## Topics completed

- Phase 0: Docker + Postgres via compose; psql basics; git hygiene; staging area; untracked vs ignored; branch → PR → CodeRabbit → reply → merge commit
- Infra debugging: containers stuck in `Created` → missing WSL → WSL 2 backend
- Week 1 (Days 4–6): ON DELETE semantics; time-zone foundations; Drizzle setup on 1.0 RC; fail-fast env; `pg_hba`; checkpoint 7/10
- **W2 D1:** keys and identity (natural vs surrogate; `serial` vs `GENERATED ALWAYS` vs `BY DEFAULT`; gaps; `bigint` identity; `uuid`); constraint names; `ON_ERROR_STOP`; sandbox schema
- **W2 D2:** UNIQUE scope ("unique within what?"); `playlist_songs` ON DELETE design
- **W2 D3:** per-FK ON DELETE + nullability; first live schema change (one atomic `ALTER TABLE`); never edit an applied script; RESTRICT `23001` vs NO ACTION `23503`; cascade counts; SQLSTATE classes; text types; TEMP tables
- **W2 D4:** error classes → API responses; money (float drift, `numeric` rounding vs overflow, numeric as string); boolean NULL third state; time types (`timestamptz` input uses the session zone; `timestamp` drops offsets; `::date` per zone)
- **W2 D5:** time-zone direction ✅; `pg_temp.` qualification; when to stop iterating on a review; teaching the reviewer (`-- DEMO:` labels + narrow path instruction, verified on PR #7); `cat -A`, `sed` append; the time-types exercise **resets** the session time zone to UTC at the end (a true restore of whatever zone the session started with would capture `current_setting('TimeZone')` with `\gset` first)
- **W2 D6:** weekly checkpoint 7/10; reread-and-tick-off habit; Week 2 Cornell notes; reset vs restore distinction (PR #8 review)

## Weak areas to revisit

- **Answer every part:** reread the question, tick off each requirement (W2 checkpoint: 6 partials)
- Copy-over slips between similar queries (aliases, column names)
- `numeric(p,s)` rounds at the (s+1)th decimal: `1234.567` → `1234.57`
- `timestamp` silently drops an offset; `::date` returns only a date in the session zone
- RESTRICT `23001` vs NO ACTION `23503`
- TEMP fix goes **before** `CREATE`: `DROP TABLE IF EXISTS pg_temp.<name>;`
- Claims that match the change — over-claims 9 (PR #8: "restore" for what is a reset to UTC)
- Drizzle API spelling: `.notNull()`, `timestamp(..., { withTimezone: true })`, `numeric(..., { precision, scale })`, `.generatedAlwaysAsIdentity()`

## Spaced-repetition queue

| Due                | Item                                                                                                             |
| ------------------ | ---------------------------------------------------------------------------------------------------------------- |
| W3 D1              | One query: parent with child count + `COALESCE(SUM)` + `AVG` (GROUP BY, aliases, column names)                   |
| W3 D1              | `numeric(p,s)`: where rounding happens; max value                                                                |
| W3 D1              | `timestamp` vs `timestamptz` input; `::date` output                                                              |
| W3 D2              | RESTRICT vs NO ACTION codes; why one atomic `ALTER TABLE`                                                        |
| W3 D2              | Junction table: spot a wrongly-scoped UNIQUE                                                                     |
| W3 D2              | TEMP tables: what goes wrong on a same-session re-run, and the fix                                               |
| W3 D3              | `pg_hba` rule matching; `^` range ceiling                                                                        |
| W3 D3              | Surrogate key + UNIQUE natural key; `IF NOT EXISTS` drift; `RETURNING` fixtures                                  |
| W3 D4              | Comparing `timestamp` with `timestamptz`; when to stop iterating on a review; reset vs restore a session setting |
| W3 D6 (checkpoint) | Nullable boolean counts; ON DELETE per FK; error codes → API; identity modes (passed W2 checkpoint)              |

## Open PRs and pending CodeRabbit feedback

- PR #1–#7: merged (latest `416a337`). Carry-overs: digest pinning for CI/prod later; query timeout deferred to Phase 4 (shared pool)
- **PR #8 `docs/week-2-wrap-up`:** PROGRESS.md + LEARNING_LOG.md (W2 D5 + D6). 1 Minor accepted: "restore" → "reset to UTC" (the exercise sets UTC; it doesn't restore the starting zone). Optional later: make exercise 06 truly restore with `SELECT current_setting('TimeZone') AS old_tz \gset` … `SET TIME ZONE :'old_tz';`
- Not yet covered (W3 D1): `uuid` vs identity in practice; Drizzle mapping of Week 2 types with `npm run typecheck`
- Credential drift: keeping `DATABASE_URL` in sync with the volume's credentials is a manual step (`ALTER ROLE`, update URL, rerun `db:check`)

## Senior competency matrix

| Area                          | Level                   | Evidence                                                                                                                      |
| ----------------------------- | ----------------------- | ----------------------------------------------------------------------------------------------------------------------------- |
| SQL fluency                   | Junior                  | W2 checkpoint 7/10; aggregates with LEFT JOIN still need care (GROUP BY, COALESCE, aliases)                                   |
| Data modeling                 | Junior                  | W2 checkpoint design questions ✅ (ON DELETE per FK + nullability, identity modes)                                            |
| Drizzle mastery               | Entry                   | 1.0 RC setup; identity and boolean column syntax seen. Query API not started                                                  |
| Migrations and deployment     | Junior                  | Atomic `ALTER TABLE`; never edit an applied script; reverts don't restore cascaded rows                                       |
| Performance                   | Entry                   | n/a                                                                                                                           |
| Security                      | Junior                  | `.env` ignored and verified; loopback bind; noreply email; push protection; least-privilege CodeRabbit; secrets never printed |
| Testing                       | Junior                  | Behaviour tests with evidence; same-session re-run checks; the time-types exercise resets the session time zone to UTC        |
| Code review and communication | Junior → Mid (emerging) | Knows when to stop iterating; tuned the reviewer with a verified path instruction                                             |
| Mentoring                     | Entry                   | n/a                                                                                                                           |

## Next session plan (Week 3, Day 1)

1. **PR #8:** confirm the re-review → merge (merge commit) if not done
2. **Warm-up:** W3 D1 items (one-query aggregate, numeric rounding, timestamp input / `::date`)
3. **`uuid` vs identity** in practice (`gen_random_uuid()`, `uuidv7()`), then the **Drizzle mapping** of Week 2's types, checked with `npm run typecheck`
4. **Concept: normalization (2NF, 3NF)** and when to deliberately denormalize
5. Start sketching the **Phase 1 gate project** domain (ERD for a booking or inventory system)
6. PRs: mentor writes commit messages and PR title + description (Conventional Commits; template What / Why / How / Migration impact / What I learned / Questions for reviewers)
7. **Week 3 end (Day 6):** checkpoint + Week 3 Cornell notes (mentor writes them)
