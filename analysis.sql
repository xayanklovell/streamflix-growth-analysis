-- StreamFlix Growth Analysis - SQL Project 2

-- Section A: Dates and time

-- Q1: Count how many users signed up in each month.
-- Keep the year and month so dates in the same month form one group.
SELECT strftime('%Y-%m', signup_date) AS signup_month,
       COUNT(*) AS signups
FROM users
GROUP BY signup_month
ORDER BY signup_month;

-- Q2: Total revenue collected each month, earliest month first.
-- Use actual payments rather than the current subscription price.
SELECT strftime('%Y-%m', pay_date) AS payment_month,
       SUM(amount) AS revenue
FROM payments
GROUP BY payment_month
ORDER BY payment_month;

-- Q3: Cancelled users and days subscribed, longest first.
-- julianday() converts both dates to day numbers before subtraction.
SELECT full_name,
       CAST(julianday(cancel_date) - julianday(signup_date) AS INTEGER)
           AS days_subscribed
FROM users
WHERE cancel_date IS NOT NULL
ORDER BY days_subscribed DESC, user_id;

-- Q4: Average age for each subscription plan.
-- AVG ignores NULL ages; unknown ages are not treated as zero.
SELECT plan,
       ROUND(AVG(age), 1) AS average_age
FROM users
GROUP BY plan
ORDER BY plan;

-- Section B: CTEs

-- Q5: Users whose watch time is above the overall viewer average.
-- Match the brief's checkpoint by averaging users with recorded views.
-- The three users with no views are outside this viewer average.
WITH watch_time AS (
    SELECT user_id,
           SUM(minutes_watched) AS total_minutes
    FROM views
    GROUP BY user_id
)
SELECT u.full_name,
       w.total_minutes
FROM watch_time w
JOIN users u ON w.user_id = u.user_id
WHERE w.total_minutes > (SELECT AVG(total_minutes) FROM watch_time)
ORDER BY w.total_minutes DESC, u.user_id;

-- Q6: Collected revenue per plan and its share of all revenue.
-- The CTE totals payments once for each plan before calculating shares.
WITH plan_revenue AS (
    SELECT u.plan,
           SUM(p.amount) AS revenue
    FROM payments p
    JOIN users u ON p.user_id = u.user_id
    GROUP BY u.plan
)
SELECT plan,
       revenue,
       ROUND(100.0 * revenue / (SELECT SUM(revenue) FROM plan_revenue), 2)
           AS revenue_share_pct
FROM plan_revenue
ORDER BY revenue DESC, plan;

-- Q7: Shows played more often than the average number of plays per show.
-- COUNT(v.view_id) keeps an unwatched show's play count at zero.
WITH show_plays AS (
    SELECT s.show_id,
           s.title,
           COUNT(v.view_id) AS plays
    FROM shows s
    LEFT JOIN views v ON s.show_id = v.show_id
    GROUP BY s.show_id, s.title
)
SELECT title,
       plays
FROM show_plays
WHERE plays > (SELECT AVG(plays) FROM show_plays)
ORDER BY plays DESC, show_id;

-- Q8: The single most engaged user in each country.
-- Normalise country spelling and include users with zero watch time.
-- If watch times tie, the lower user_id wins so each country has one row.
WITH user_watch_time AS (
    SELECT u.user_id,
           u.full_name,
           LOWER(TRIM(u.country)) AS country,
           COALESCE(SUM(v.minutes_watched), 0) AS total_minutes
    FROM users u
    LEFT JOIN views v ON u.user_id = v.user_id
    GROUP BY u.user_id, u.full_name, LOWER(TRIM(u.country))
)
SELECT w.country,
       w.full_name,
       w.total_minutes
FROM user_watch_time w
WHERE w.user_id = (
    SELECT other.user_id
    FROM user_watch_time other
    WHERE other.country = w.country
    ORDER BY other.total_minutes DESC, other.user_id
    LIMIT 1
)
ORDER BY w.country;

-- Section C: Window functions - ranking (Q9-Q13)

-- Q9: Rank every show by its number of plays, most-played first.
-- RANK gives tied play counts the same rank and skips the next positions.
WITH show_plays AS (
    SELECT s.show_id,
           s.title,
           COUNT(v.view_id) AS plays
    FROM shows s
    LEFT JOIN views v ON s.show_id = v.show_id
    GROUP BY s.show_id, s.title
)
SELECT title,
       plays,
       RANK() OVER (ORDER BY plays DESC) AS play_rank
FROM show_plays
ORDER BY plays DESC, show_id;

-- Q10: The most-played show in each genre using ROW_NUMBER.
-- PARTITION BY starts a separate row numbering sequence for each genre.
-- If plays tie, the lower show_id wins so only one show is returned.
WITH show_plays AS (
    SELECT s.show_id,
           s.title,
           s.genre,
           COUNT(v.view_id) AS plays
    FROM shows s
    LEFT JOIN views v ON s.show_id = v.show_id
    GROUP BY s.show_id, s.title, s.genre
),
ranked_shows AS (
    SELECT title,
           genre,
           plays,
           ROW_NUMBER() OVER (
               PARTITION BY genre
               ORDER BY plays DESC, show_id
           ) AS genre_position
    FROM show_plays
)
SELECT genre,
       title,
       plays
FROM ranked_shows
WHERE genre_position = 1
ORDER BY genre;

-- Q11: Rank all users within their plan by total watch time.
-- LEFT JOIN includes non-viewers with zero minutes; tied totals share a rank.
WITH user_watch_time AS (
    SELECT u.user_id,
           u.full_name,
           u.plan,
           COALESCE(SUM(v.minutes_watched), 0) AS total_minutes
    FROM users u
    LEFT JOIN views v ON u.user_id = v.user_id
    GROUP BY u.user_id, u.full_name, u.plan
)
SELECT plan,
       full_name,
       total_minutes,
       RANK() OVER (
           PARTITION BY plan
           ORDER BY total_minutes DESC
       ) AS plan_rank
FROM user_watch_time
ORDER BY plan, plan_rank, user_id;

-- Q12: Each show's percentage of all plays using a window total.
-- OVER () calculates one denominator across every show in the result.
WITH show_plays AS (
    SELECT s.show_id,
           s.title,
           s.genre,
           COUNT(v.view_id) AS plays
    FROM shows s
    LEFT JOIN views v ON s.show_id = v.show_id
    GROUP BY s.show_id, s.title, s.genre
)
SELECT title,
       genre,
       plays,
       ROUND(100.0 * plays / SUM(plays) OVER (), 2) AS play_share_pct
FROM show_plays
ORDER BY plays DESC, show_id;

-- Q13: Split all users into four engagement quartiles.
-- Quartile 1 has the highest watch time; zero-view users are included.
-- user_id makes the allocation deterministic when watch times tie.
WITH user_watch_time AS (
    SELECT u.user_id,
           u.full_name,
           COALESCE(SUM(v.minutes_watched), 0) AS total_minutes
    FROM users u
    LEFT JOIN views v ON u.user_id = v.user_id
    GROUP BY u.user_id, u.full_name
)
SELECT full_name,
       total_minutes,
       NTILE(4) OVER (ORDER BY total_minutes DESC, user_id) AS quartile
FROM user_watch_time
ORDER BY total_minutes DESC, user_id;

-- Section D: Window functions - trends over time

-- Q14: Monthly revenue and its running total, earliest month first.
-- The window adds every monthly row from the first through the current row.
WITH monthly_revenue AS (
    SELECT strftime('%Y-%m', pay_date) AS payment_month,
           SUM(amount) AS revenue
    FROM payments
    GROUP BY payment_month
)
SELECT payment_month,
       revenue,
       SUM(revenue) OVER (
           ORDER BY payment_month
           ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
       ) AS running_revenue
FROM monthly_revenue
ORDER BY payment_month;

-- Q15: Monthly signups and their change from the previous month.
-- The first change is NULL because no earlier month is recorded.
WITH monthly_signups AS (
    SELECT strftime('%Y-%m', signup_date) AS signup_month,
           COUNT(*) AS signups
    FROM users
    GROUP BY signup_month
)
SELECT signup_month,
       signups,
       signups - LAG(signups) OVER (ORDER BY signup_month) AS signup_change
FROM monthly_signups
ORDER BY signup_month;

-- Q16: Monthly revenue and its percentage change from the previous month.
-- NULLIF avoids dividing by zero; the first month has no comparison value.
WITH monthly_revenue AS (
    SELECT strftime('%Y-%m', pay_date) AS payment_month,
           SUM(amount) AS revenue
    FROM payments
    GROUP BY payment_month
),
revenue_comparison AS (
    SELECT payment_month,
           revenue,
           LAG(revenue) OVER (ORDER BY payment_month) AS previous_revenue
    FROM monthly_revenue
)
SELECT payment_month,
       revenue,
       ROUND(100.0 * (revenue - previous_revenue)
             / NULLIF(previous_revenue, 0), 2) AS revenue_change_pct
FROM revenue_comparison
ORDER BY payment_month;

-- Q17: User 1's views and days since their previous view.
-- view_id resolves same-date ordering; the first gap is NULL.
SELECT view_id,
       watch_date,
       minutes_watched,
       CAST(
           julianday(watch_date)
           - julianday(LAG(watch_date) OVER (ORDER BY watch_date, view_id))
           AS INTEGER
       ) AS days_since_previous_view
FROM views
WHERE user_id = 1
ORDER BY watch_date, view_id;

-- Section E: Cohort and retention

-- Q18: Signup cohorts, their currently active users and retention percentage.
-- This is active status at the dataset snapshot, not equal-age retention.
WITH cohort_users AS (
    SELECT strftime('%Y-%m', signup_date) AS signup_month,
           COUNT(*) AS total_users,
           SUM(CASE WHEN is_active = 1 THEN 1 ELSE 0 END) AS active_users
    FROM users
    GROUP BY signup_month
)
SELECT signup_month,
       total_users,
       active_users,
       ROUND(100.0 * active_users / total_users, 1) AS retention_pct
FROM cohort_users
ORDER BY signup_month;

-- Q19: All signup cohorts ordered from highest to lowest retention.
-- The first and last rows identify the best and worst recorded percentages.
-- Newer cohorts have had less time to cancel, and June contains only one user.
WITH cohort_users AS (
    SELECT strftime('%Y-%m', signup_date) AS signup_month,
           COUNT(*) AS total_users,
           SUM(CASE WHEN is_active = 1 THEN 1 ELSE 0 END) AS active_users
    FROM users
    GROUP BY signup_month
)
SELECT signup_month,
       total_users,
       active_users,
       ROUND(100.0 * active_users / total_users, 1) AS retention_pct
FROM cohort_users
ORDER BY retention_pct DESC, signup_month;

-- Q20: Is first-week viewing associated with fewer recorded cancellations?
-- First week means days 0-6 after signup; day 7 is outside the window.
-- Include only complete seven-day windows within viewing data through June 30.
-- The result is a snapshot association, not a causal or 30-day churn estimate.
WITH first_week_engagement AS (
    SELECT u.user_id,
           u.is_active,
           COUNT(v.view_id) AS first_week_plays
    FROM users u
    LEFT JOIN views v
        ON u.user_id = v.user_id
       AND v.watch_date >= u.signup_date
       AND v.watch_date < date(u.signup_date, '+7 days')
    WHERE date(u.signup_date, '+7 days') <= '2026-07-01'
    GROUP BY u.user_id, u.is_active
)
SELECT CASE
           WHEN first_week_plays > 0 THEN 'First-week viewer'
           ELSE 'No first-week views'
       END AS engagement_group,
       COUNT(*) AS users,
       SUM(CASE WHEN is_active = 0 THEN 1 ELSE 0 END) AS cancelled_users,
       ROUND(100.0 * SUM(CASE WHEN is_active = 0 THEN 1 ELSE 0 END)
             / COUNT(*), 2) AS cancelled_pct
FROM first_week_engagement
GROUP BY engagement_group
ORDER BY cancelled_pct, engagement_group;
