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
