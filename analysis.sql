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
