# PROGRESS.md: Drizzle Track

## Current position

- **Phase:** 0 (Setup and Baseline): complete once PR #3 merges
- **Week:** 1
- **Day:** 5 complete (Drizzle project setup, first TCP connection from code, GUI client)
- **Status:** Diagnostic ✅ · Postgres in Docker ✅ · Repo + secret protection ✅ · CodeRabbit ✅ · PR #1 ✅ · PR #2 ✅ · Drizzle + TypeScript setup ✅ · env validation + real connection check ✅ · `drizzle.config.ts` ✅ · GUI client ✅ · PR #3 open
- **Next:** Day 6 light review day (weekly checkpoint) → Week 1 Cornell notes → Phase 1 (Week 2)

## Environment

| Item               | Version / status                                                                                                                 |
| ------------------ | -------------------------------------------------------------------------------------------------------------------------------- |
| OS / shell         | Windows, Git Bash, VS Code                                                                                                       |
| Node.js            | v26.14.0 (npm 11.21.3; npm 12 available, deferred)                                                                               |
| Docker Desktop     | 4.101.0, Engine 29.10.1, WSL 2 backend (WSL 3.0.5)                                                                               |
| Docker Compose     | v5.8.1                                                                                                                           |
| PostgreSQL         | 18.7 (`postgres:18`), container `drizzle-journey-db`, `127.0.0.1:5432`, volume `drizzle-journey_pgdata`; SSL off (loopback only) |
| drizzle-orm        | **1.0.0-rc.6 (pinned exactly)** — `latest` tag is still 0.45.4; upgrades only via a dedicated PR after reading the changelog     |
| drizzle-kit        | **1.0.0-rc.6 (pinned exactly)** — `latest` tag 0.31.11                                                                           |
| pg (node-postgres) | ^8.23.1                                                                                                                          |
| TypeScript         | 7.0.2 (`noEmit`, strict, `nodenext`, `noUncheckedIndexedAccess`)                                                                 |
| tsx                | ^4.23.16 (esbuild postinstall denied via `allowScripts`; not needed)                                                             |
| Env loading        | Node built-in `process.loadEnvFile()` (no dotenv)                                                                                |
| GUI client         | VS Code "PostgreSQL" extension (Microsoft), SSL mode disabled                                                                    |
| GitHub CLI (`gh`)  | not installed (using the browser)                                                                                                |
| Repo               | github.com/thedevpaulmaloka/drizzle-journey (public; secret scanning + push protection on)                                       |
| CodeRabbit         | Free plan (rate-limited: 10 reviews/hour); `.coderabbit.yaml` V2, profile `chill`                                                |

## Diagnostic results (complete, Days 1–3)

| #   | Topic                      | Result                                                                                       |
| --- | -------------------------- | -------------------------------------------------------------------------------------------- |
| 1a  | 1:many, where the FK goes  | ✅                                                                                           |
| 1b  | 1NF / list of IDs in a row | ❌ → ✅                                                                                      |
| 2   | Money type                 | ✅                                                                                           |
| 3   | NULL semantics             | ❌ → ✅                                                                                      |
| 4   | INNER vs LEFT JOIN         | ❌ → ✅                                                                                      |
| 5   | GROUP BY with zero counts  | 🟡 → ✅                                                                                      |
| 6   | FK `ON DELETE` actions     | ❌ → 🟡 (Day 4) → ✅ (Day 5: predicted SET NULL + NOT NULL → `23502`, statement rolled back) |
| 7   | Drizzle schema → SQL       | ❌ → ✅ for spotting problems                                                                |
| T1  | INNER JOIN + ORDER BY      | ✅                                                                                           |
| T2  | Gym schema (many-to-many)  | ✅ structure / 🟡 constraints                                                                |
| T3  | Fix a Drizzle query        | Skipped                                                                                      |

## Starting-level summary

- **Level:** solid Entry, above-average learning speed. Standard Phase 1 pace (Weeks 2–4).
- **Strengths:** fixes misconceptions within 1–2 days on new data; transfers patterns; clean SQL; asks good "do I need this?" questions (dotenv).
- **Gaps:** constraints beyond NOT NULL; normalization beyond 1NF; Drizzle query API (not started).

## Topics completed

- Phase 0: Docker + Postgres via compose; psql basics; git hygiene; staging area; untracked vs ignored; branch → PR → CodeRabbit → reply → merge commit
- Infra debugging: containers stuck in `Created` → missing WSL → WSL 2 backend
- Day 4: ON DELETE semantics; time-zone foundations; Drizzle schema review (6/6); PR #2 review lessons (GROUP BY, FK type, credential drift)
- Day 5: statement atomicity (a failed statement rolls back fully); date rollover across time zones; `git status` column meaning; npm `dist-tags` and choosing 0.x stable vs 1.0 RC; exact pinning vs `^` ranges; `deduped`; install-script supply-chain risk and `allowScripts`; policy (`package.json`) vs record (`package-lock.json`); `git diff` ignores untracked files; minimal strict `tsconfig`; fail-fast env validation with `process.loadEnvFile()` (ENOENT tolerated); reading a stack trace; Drizzle + node-postgres `Pool` client; `execute()` result union narrowed with `Array.isArray`; TCP vs socket (`inet_server_addr`); `pg_hba.conf` first-match rules (`scram-sha-256` for TCP from outside the container); `drizzle.config.ts` line by line; migrations folder is committed; SSL off only for loopback

## Weak areas to revisit

- `pg_hba` rules: first match wins; `address` is where the client connects _from_ as Postgres sees it
- Predicting auth/network behaviour (answered "I don't know" twice on Day 5 before seeing evidence)
- Constraints: UNIQUE (incl. composite), CHECK
- Drizzle API spelling: `.notNull()`, `timestamp(..., { withTimezone: true })`, `numeric(..., { precision, scale })`
- Writing rules with their conditions ("X, unless…")

## Spaced-repetition queue

| Due   | Item                                                                    |
| ----- | ----------------------------------------------------------------------- |
| Day 6 | When does an aggregate need `GROUP BY`, and when not?                   |
| Day 6 | FK type for a table whose primary key is `uuid`                         |
| Day 6 | Many-to-many with a junction table + composite UNIQUE (write it in SQL) |
| Day 6 | `numeric(p, s)` meaning                                                 |
| Day 6 | NULL predicates (`<>`, `IS DISTINCT FROM`)                              |
| Day 6 | `^8.23.1` vs `1.0.0-rc.6` in package.json: what each allows             |
| Day 7 | INNER vs LEFT JOIN row counts                                           |
| Day 7 | 1NF in one sentence + the fix                                           |
| Day 7 | Socket vs TCP: which `pg_hba` row applies, and was a password needed?   |
| Day 8 | Spot the problems in a Drizzle table                                    |
| Day 8 | ON DELETE SET NULL with NOT NULL (passed Day 5)                         |
| Day 8 | `timestamptz` conversion incl. date rollover (passed Day 5)             |
| Day 9 | GROUP BY + `COUNT(col)` with zero rows                                  |

## Open PRs and pending CodeRabbit feedback

- PR #1 `feat/repo-skeleton`: merged (`dfa67f7`). Carry-over: digest pinning for CI/prod later
- PR #2 `docs/progress-and-log`: merged (`b85497b`). Credential drift: `db:check` proves the URL logs in; keeping `DATABASE_URL` in sync with the volume's credentials is still a manual step
- PR #3 `feat/drizzle-setup`: open — handle CodeRabbit feedback at the start of Day 6

## Senior competency matrix

| Area                          | Level            | Evidence                                                                                                                                                                                                      |
| ----------------------------- | ---------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| SQL fluency                   | Entry → Junior   | Q3–Q5 corrected on new data; T1                                                                                                                                                                               |
| Data modeling                 | Junior           | T2 junction table; phone_numbers 1NF fix; Day 4 schema review 6/6                                                                                                                                             |
| Drizzle mastery               | Entry            | Project set up on 1.0 RC with reasoned version choice; typed client; config understood. Query API not started                                                                                                 |
| Migrations and deployment     | Entry            | `drizzle.config.ts`; knows migrations are committed and run by CI                                                                                                                                             |
| Performance                   | Entry            | n/a                                                                                                                                                                                                           |
| Security                      | Junior           | `.env` ignored and verified; loopback bind; noreply email; push protection; least-privilege CodeRabbit; denied unneeded install script; secrets never printed in errors; `pg_hba` + SSL-on-loopback reasoning |
| Testing                       | not assessed yet | n/a                                                                                                                                                                                                           |
| Code review and communication | Entry → Junior   | PR #2: 5 review comments evaluated and fixed; commit bodies explain decisions                                                                                                                                 |
| Mentoring                     | Entry            | n/a                                                                                                                                                                                                           |

## Next session plan (Week 1, Day 6: light review day)

1. **PR #3:** handle CodeRabbit feedback → reply → merge (merge commit). Phase 0 complete.
2. **Weekly checkpoint (10 questions):** write-the-SQL, predict-the-result, spot-the-bug, short explanation — covering Days 1–5
3. **Week 1 Cornell study notes:** mentor writes them (cue questions | notes | summary) covering Days 1–6
4. **Preview Phase 1 (Week 2):** relational model in depth, data types, constraints
5. PRs: mentor writes commit messages and PR title + description (Conventional Commits; template What / Why / How / Migration impact / What I learned / Questions for reviewers)
