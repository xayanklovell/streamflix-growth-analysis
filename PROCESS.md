# Project journal

## Setup and approach

The full brief and original setup SQL were saved in a separate `streamflix-growth-analysis` project. The setup was run in SQLite Online and independently checked in a fresh SQLite database. The counts matched the brief: 20 users, 14 shows, 120 views and 69 payments. The original supplied files were preserved without changes.

The analysis was built in the brief's order: dates, CTEs, ranking, monthly trends, then cohorts and retention. Each query has a numbered comment and a short explanation of its calculation. Completed sections were saved in separate commits with descriptive names.

## Working through the new concepts

The main conceptual challenge was choosing which rows belong in a calculation. `GROUP BY` collapses rows into summaries, while a window function calculates across rows and keeps the rows available in the output. Q11 combines both: a CTE first makes one watch-time total per user, then `RANK()` compares those totals inside each plan.

The distinction between `RANK()` and `ROW_NUMBER()` matters when values tie. Q9 keeps shared ranks for equally played shows. Q10 needs one winner per genre, so `ROW_NUMBER()` uses `show_id` to break ties consistently. A second CTE makes the row number available for the final filter.

For time analysis, Q14 first groups payments by month before calculating a running total. Q15-Q17 use `LAG()` to compare with the previous recorded row. The first comparison remains NULL because no earlier row exists; replacing it with zero would change its meaning.

## Specific problems and decisions

- **Q5's average:** the wording could include every subscriber, but its nine-user checkpoint follows the brief's example and averages the 17 users with recorded views. Including all 20 users with zero minutes instead gives 11 above-average users. The query comment makes the chosen population explicit. Q11 and Q13 include all 20 users.
- **Messy countries:** `LOWER(TRIM(country))` merges the three South Africa spellings in Q8 so they do not become separate country groups.
- **Missing values:** `AVG(age)` ignores unknown ages in Q4. `LEFT JOIN`, `COUNT(view_id)` and `COALESCE()` preserve zero-view users and avoid counting an unmatched join row as a play.
- **Percentages:** calculations use `100.0` to avoid integer division. Q16 also uses `NULLIF()` to protect a zero denominator.
- **First-week boundary:** Q20 counts views from signup through days 0-6. A view exactly seven days later is outside that window. David Mwangi's first view is on day 7, which makes this a useful boundary check.
- **Retention interpretation:** the active flag is a snapshot. June's one subscriber and shorter observation time cannot establish that June acquired better subscribers. Q20's cancellation comparison also describes an association rather than an effect of watching.

## Validation and write-ups

Queries were executed against fresh SQLite data and checked against the supplied checkpoints. Checks also covered all-user inclusion, tied ranks, five users per engagement quartile, monthly totals and unchanged source row counts. The complete script was run in SQLite Online, with separate result sets inspected for the window and retention queries.

The findings report uses query numbers beside its numerical claims. Genre totals are aggregated from Q12's raw play counts rather than rounded percentages, which can add to 100.01%. Payments are treated as paid-month markers, and the report keeps sample-size and observation-window limits alongside the conclusions.

## Tools and assistance

SQLite Online was the working SQL tool, with Git and GitHub used to save the project in stages. AI support was used for the `strftime()` explanation, drafting SQL and report text, and checking results. The comments and calculation choices support a line-by-line review of the SQL.
