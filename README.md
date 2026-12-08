# StreamFlix Growth Analysis

SQL Project 2 for Melsoft Academy's Data Science Practitioner programme. This project investigates StreamFlix's growth, revenue, engagement and subscriber retention across January to June 2026 using dates, CTEs and window functions.

- **Student:** Xayan Kyle Lovell
- **Cohort:** September 2025
- **Status:** Q1-Q10 complete and tested. Q11-Q20 and the final write-ups remain.

## Project files

- [sql-project2-streamflix.pdf](sql-project2-streamflix.pdf) - the supplied assignment brief.
- [streamflix_v2_setup.sql](streamflix_v2_setup.sql) - the supplied database setup and sample data.
- [analysis.sql](analysis.sql) - numbered analysis queries, added as each section is completed.

## Run the project

1. Open [SQLite Online](https://sqliteonline.com/) and select SQLite.
2. Run the whole `streamflix_v2_setup.sql` file in a fresh database. It drops and recreates the project tables.
3. Check the row counts: 20 users, 14 shows, 120 views and 69 payments.
4. Run completed queries from `analysis.sql` in that same database.

The final submission will also include `FINDINGS.md`, `PROCESS.md` and three headline findings here.

## Current progress

- Section A (Q1-Q4): dates, monthly signups and revenue, subscription duration and average ages.
- Section B (Q5-Q8): CTEs for engagement, plan revenue shares, popular shows and country leaders.
- Section C (Q9-Q10): show rankings and the most-played show in each genre.

Continue from Q11, which ranks users within each subscription plan by total watch time.
