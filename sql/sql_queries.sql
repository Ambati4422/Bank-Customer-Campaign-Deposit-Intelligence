-- Bank Customer Campaign & Deposit Intelligence — SQL analysis (SQLite)
-- Table: bank_campaign (loaded from bank_campaign_cleaned.csv)

-- Q1. Conversion by job (HAVING keeps segments with enough customers)
SELECT job,
       COUNT(*) AS customers,
       SUM(subscribed) AS subscribed_count,
       ROUND(AVG(subscribed) * 100, 1) AS conversion_pct
FROM bank_campaign
GROUP BY job
HAVING COUNT(*) >= 200
ORDER BY conversion_pct DESC;

-- Q2. Top age + job segments (minimum 200 customers)
SELECT age_group,
       job,
       COUNT(*) AS customers,
       ROUND(AVG(subscribed) * 100, 1) AS conversion_pct
FROM bank_campaign
GROUP BY age_group, job
HAVING COUNT(*) >= 200
ORDER BY conversion_pct DESC
LIMIT 10;
-- Top: 65+ retired 44.4% (635), 18-25 student 36.1% (410)

-- Q3. Month ranking with CTE + RANK()
WITH month_stats AS (
    SELECT month,
           COUNT(*) AS customers,
           SUM(subscribed) AS subscribed_count,
           AVG(subscribed) * 100 AS conversion_pct
    FROM bank_campaign
    GROUP BY month
)
SELECT month,
       customers,
       subscribed_count,
       ROUND(conversion_pct, 1) AS conversion_pct,
       RANK() OVER (ORDER BY conversion_pct DESC) AS conversion_rank
FROM month_stats
ORDER BY conversion_rank;
-- March rank 1 (52.0%, small volume), May rank 12 (6.7%, largest volume)

-- Q4. Previous campaign outcome
SELECT poutcome,
       COUNT(*) AS customers,
       ROUND(AVG(subscribed) * 100, 1) AS conversion_pct
FROM bank_campaign
GROUP BY poutcome
ORDER BY conversion_pct DESC;
-- success 64.7% — strongest pre-call signal

-- Q5. Call-count fatigue
SELECT calls_group,
       COUNT(*) AS customers,
       ROUND(AVG(subscribed) * 100, 1) AS conversion_pct
FROM bank_campaign
GROUP BY calls_group
ORDER BY MIN(campaign);
-- 1 call 14.6% -> 6+ calls 5.8%

-- Q6. Priority tier capture
SELECT priority_tier,
       COUNT(*) AS customers,
       SUM(subscribed) AS subscriptions,
       ROUND(AVG(subscribed) * 100, 1) AS conversion_pct,
       ROUND(100.0 * SUM(subscribed) / (SELECT SUM(subscribed) FROM bank_campaign), 1) AS capture_pct
FROM bank_campaign
GROUP BY priority_tier
ORDER BY conversion_pct DESC;
-- High 53.5%, Medium 21.6%, Low 8.2%; High+Medium capture 40.8% (in-sample backtest)
