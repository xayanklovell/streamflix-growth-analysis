# StreamFlix Growth Analysis

SQL Project 2 for Melsoft Academy's Data Science Practitioner programme. This project investigates StreamFlix's growth, revenue, engagement and subscriber retention across January to June 2026 using dates, CTEs and window functions.

- **Student:** Xayan Kyle Lovell
- **Cohort:** September 2025
- **Status:** All 20 queries and project write-ups are complete. Queries were tested in SQLite and SQLite Online.

## Project files

- [sql-project2-streamflix.pdf](sql-project2-streamflix.pdf) - the supplied assignment brief.
- [streamflix_v2_setup.sql](streamflix_v2_setup.sql) - the supplied database setup and sample data.
- [analysis.sql](analysis.sql) - all 20 numbered, commented queries.
- [FINDINGS.md](FINDINGS.md) - the growth report, numerical evidence and recommendations.
- [PROCESS.md](PROCESS.md) - the project approach, technical challenges, validation and tools used.

## Run the project

1. Open [SQLite Online](https://sqliteonline.com/) and select SQLite.
2. Run the whole `streamflix_v2_setup.sql` file in a fresh database. It drops and recreates the project tables.
3. Check the row counts: 20 users, 14 shows, 120 views and 69 payments.
4. Run the whole `analysis.sql` file in that same database, or select and run one complete numbered query at a time.
5. When running the whole file, use the numbered result buttons to view Q1-Q20. The final result is Q20.

SQLite Online's memory database can reset when the session closes. If a table is missing, run the setup again before the analysis. Keep the SQL files as the saved source of the project.

## Three headline findings

- **Growth slowed in June:** recorded revenue reached R2,683, up 1.90% from May, while monthly signups fell from four to one (Q1, Q16).
- **Premium generated half of revenue:** its R5,373 contributed 50.30% of the R10,681 recorded across six months (Q6, Q14).
- **First-week engagement is worth testing:** none of five first-week viewers were marked cancelled, compared with five of fifteen other users. This small snapshot does not prove that viewing prevents cancellation (Q20).

## Dataset

| Table | Rows | Meaning of one row |
|---|---:|---|
| `users` | 20 | A subscriber, with signup date, plan and recorded active status |
| `shows` | 14 | A title and its genre, rating and duration |
| `views` | 120 | A recorded viewing event |
| `payments` | 69 | A user's payment for a month |

Viewing and payment records link to `users` through `user_id`; viewing records link to `shows` through `show_id`. Dates cover January-June 2026. The supplied data includes four missing ages, one missing rating and inconsistent country capitalization.

## Analysis and skills

| Section | Queries | Main techniques |
|---|---|---|
| Dates and time | Q1-Q4 | `strftime()`, `julianday()`, monthly grouping, NULL handling |
| CTEs | Q5-Q8 | `WITH`, joins, aggregation, percentages, country normalization |
| Window ranking | Q9-Q13 | `RANK()`, `ROW_NUMBER()`, `PARTITION BY`, `SUM() OVER ()`, `NTILE(4)` |
| Trends over time | Q14-Q17 | Running totals, `LAG()`, month-over-month change, viewing gaps |
| Cohorts and retention | Q18-Q20 | Signup cohorts, conditional aggregation, first-week viewing windows |

Q5 follows the brief's checkpoint by averaging the 17 users with recorded views. Q11 and Q13 include all 20 users, with zero minutes for non-viewers. Play counts represent viewing events, not distinct viewers. Q10 breaks equal play counts by `show_id` to return one title per genre.

## Interpretation limits

This is a small training dataset. Retention is the share of a cohort still marked active in the recorded snapshot, with unequal observation time between cohorts. Payment dates identify paid months rather than exact transaction times, and historical plan changes are unavailable. The full report explains these limits beside its conclusions.
