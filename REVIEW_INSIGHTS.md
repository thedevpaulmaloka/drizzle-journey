# Review Insights

Recurring feedback categories from CodeRabbit and mentor reviews.
Goal: watch these counts shrink over time.

| Category                                                      | Count | First seen    | Last seen     | Notes                                                                                                                                                                                        |
| ------------------------------------------------------------- | ----- | ------------- | ------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | --- |
| Credentials drift (same secret in two places)                 | 1     | PR #1         | PR #1         | `DATABASE_URL` duplicates `POSTGRES_PASSWORD`. A presence check isn't enough: keep the URL in sync with the credentials stored in the volume, and prove it with a real connection at startup |
| Health check ≠ auth check                                     | 1     | PR #1         | PR #1         | `pg_isready` doesn't prove login works                                                                                                                                                       |
| Image pinning                                                 | 1     | PR #1         | PR #1         | Major tag locally; digest for CI/prod                                                                                                                                                        |
| Missing composite UNIQUE on junction table                    | 1     | Diagnostic T2 | Day 4 warm-up | Caught it myself on Day 4                                                                                                                                                                    |
| Over-general rules in notes ("always X" without the "unless") | 4     | PR #2         | PR #2         | GROUP BY, FK type, SET NULL (log + progress); write the condition, not just the rule                                                                                                         |     |
