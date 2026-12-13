# PROGRESS.md: Drizzle Track

## Current position

- **Phase:** 0 (Setup and Baseline)
- **Week:** 1
- **Day:** 4 complete (warm-up + housekeeping PR; Drizzle setup moved to Day 5)
- **Status:** Diagnostic ✅ · Postgres in Docker ✅ · GitHub repo + secret protection ✅ · CodeRabbit ✅ · PR #1 merged ✅ · PR #2 (docs: progress, learning log, review insights) open
- **Phase 0 remaining:** Node/TypeScript project with Drizzle + drizzle-kit + driver, env validation at startup, `drizzle.config.ts` explained, first TCP connection from Node, GUI client

## Environment

| Item              | Version / status                                                                                        |
| ----------------- | ------------------------------------------------------------------------------------------------------- |
| OS / shell        | Windows, Git Bash, VS Code                                                                              |
| Node.js           | v26.14.0                                                                                                |
| Docker Desktop    | 4.101.0, Engine 29.10.1, WSL 2 backend (WSL 3.0.5)                                                      |
| Docker Compose    | v5.8.1                                                                                                  |
| PostgreSQL        | 18.7 (`postgres:18`), container `drizzle-journey-db`, `127.0.0.1:5432`, volume `drizzle-journey_pgdata` |
| drizzle-orm       | not installed yet                                                                                       |
| drizzle-kit       | not installed yet                                                                                       |
| GitHub CLI (`gh`) | not installed (using the browser)                                                                       |
| Repo              | github.com/thedevpaulmaloka/drizzle-journey (public; secret scanning + push protection on)              |
| Git identity      | Paul Maloka, GitHub noreply email                                                                       |
| CodeRabbit        | Free plan (rate-limited: 10 reviews/hour); `.coderabbit.yaml` V2, profile `chill`                       |

## Diagnostic results (complete, Days 1–3)

| #   | Topic                      | Result                                                                             |
| --- | -------------------------- | ---------------------------------------------------------------------------------- |
| 1a  | 1:many, where the FK goes  | ✅                                                                                 |
| 1b  | 1NF / list of IDs in a row | ❌ → ✅ (Day 3, with guiding question)                                             |
| 2   | Money type                 | ✅                                                                                 |
| 3   | NULL semantics             | ❌ → ✅ (Day 2)                                                                    |
| 4   | INNER vs LEFT JOIN         | ❌ → ✅ (Day 2)                                                                    |
| 5   | GROUP BY with zero counts  | 🟡 → ✅ (Day 3, from memory)                                                       |
| 6   | FK `ON DELETE` actions     | ❌ → 🟡 (Day 4: RESTRICT/CASCADE right; thought SET NULL blocks the parent delete) |
| 7   | Drizzle schema → SQL       | ❌ → ✅ for spotting problems (Day 4: found all 6 issues)                          |
| T1  | INNER JOIN + ORDER BY      | ✅                                                                                 |
| T2  | Gym schema (many-to-many)  | ✅ structure / 🟡 constraints                                                      |
| T3  | Fix a Drizzle query        | Skipped                                                                            |

## Starting-level summary

- **Level:** solid Entry, above-average learning speed. Standard Phase 1 pace (Weeks 2–4).
- **Strengths:** fixes misconceptions within 1–2 days on new data; transfers patterns; clean SQL; honest about gaps ("I don't know how timezones work").
- **Gaps:** constraints beyond NOT NULL; time zones (foundation taught Day 4); normalization beyond 1NF; Drizzle API details.

## Topics completed

- Phase 0: Docker + Postgres via compose; psql basics; git hygiene; staging area; untracked vs ignored; branch → PR → CodeRabbit → reply → merge commit
- Infra debugging: containers stuck in `Created` → missing WSL → WSL 2 backend
- Day 4: ON DELETE semantics (SET NULL deletes the parent and keeps the children with NULL if the FK column is nullable; with NOT NULL the delete fails with `23502`; "orphan" is impossible with an FK); time-zone foundations (UTC, offsets, wall clock vs moment, DST, named zones); Drizzle schema review (6/6 issues); `git status` staged files show `A`

## Weak areas to revisit

- `ON DELETE SET NULL` behaviour (deletes the parent and unassigns the children only if the FK column is nullable; with NOT NULL the parent delete fails with `23502`)
- Time zones: converting between UTC and local; why named zones beat fixed offsets
- Drizzle API spelling: `.notNull()`, `timestamp(..., { withTimezone: true })`, `numeric(..., { precision, scale })`
- Being specific: name exactly what breaks, not just "there's a mismatch"
- Predict-before-run habit

## Spaced-repetition queue

| Due   | Item                                                                                      |
| ----- | ----------------------------------------------------------------------------------------- |
| Day 5 | ON DELETE SET NULL: what happens to the parent and the children?                          |
| Day 5 | Convert: a `timestamptz` moment at 18:00 UTC → Johannesburg, London winter, London summer |
| Day 5 | Untracked vs ignored vs staged in `git status`                                            |
| Day 6 | Many-to-many with a junction table + composite UNIQUE (write it in SQL)                   |
| Day 6 | `numeric(p, s)` meaning                                                                   |
| Day 6 | NULL predicates (`<>`, `IS DISTINCT FROM`)                                                |
| Day 7 | INNER vs LEFT JOIN row counts                                                             |
| Day 7 | 1NF in one sentence + the fix                                                             |
| Day 8 | Spot the problems in a Drizzle table (passed Day 4)                                       |
| Day 9 | GROUP BY + `COUNT(col)` with zero rows                                                    |

## Open PRs and pending CodeRabbit feedback

- PR #1 `feat/repo-skeleton`: merged (`dfa67f7`). Carry-over notes: `POSTGRES_PASSWORD` only applies on first init; `DATABASE_URL` duplicates credentials → validate env at startup; `pg_isready` ≠ auth works → prove with first TCP connection; digest pinning for CI/prod later
- PR #2 `docs/progress-and-log`: open — handle CodeRabbit feedback at the start of Day 5

## Senior competency matrix

| Area                          | Level            | Evidence                                                                                                       |
| ----------------------------- | ---------------- | -------------------------------------------------------------------------------------------------------------- |
| SQL fluency                   | Entry → Junior   | Q3–Q5 corrected on new data; T1                                                                                |
| Data modeling                 | Junior           | T2 junction table; phone_numbers 1NF fix; Day 4 schema review 6/6                                              |
| Drizzle mastery               | Entry            | Spots schema problems; API spelling not yet solid                                                              |
| Migrations and deployment     | Entry            | Compose setup only                                                                                             |
| Performance                   | Entry            | n/a                                                                                                            |
| Security                      | Entry → Junior   | `.env` ignored and verified; loopback bind; noreply email; push protection; least-privilege CodeRabbit install |
| Testing                       | not assessed yet | n/a                                                                                                            |
| Code review and communication | Entry            | PR #1, PR #2                                                                                                   |
| Mentoring                     | Entry            | n/a                                                                                                            |

## Next session plan (Week 1, Day 5)

1. **Warm-up:** SET NULL; time-zone conversion; git status states
2. **PR #2:** handle CodeRabbit feedback → reply → merge
3. **Node + TypeScript project:** `npm init`, TypeScript, `drizzle-orm`, `drizzle-kit`, a Postgres driver — check installed versions against the current Drizzle docs
4. **Env validation at startup** (fail fast if `DATABASE_URL` is missing) **plus a real connection check**, since a present URL can still hold the wrong password
5. **`drizzle.config.ts` line by line**; first TCP connection from Node (`SELECT 1`)
6. **GUI client** connected
7. Ship as a PR → Phase 0 complete → Phase 1 (Week 2)
8. **Day 6 (light review day):** first weekly checkpoint
