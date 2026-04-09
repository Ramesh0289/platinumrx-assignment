use PlatinumRx;

-- 1. Find the revenue we got from each sales channel in a given year
SELECT sales_channel,SUM(amount) AS total_revenue FROM clinic_sales
WHERE YEAR(datetime) = 2021
GROUP BY sales_channel;

-- 2. Find top 10 the most valuable customers for a given year
SELECT uid,SUM(amount) AS total_spent FROM clinic_sales
WHERE YEAR(datetime) = 2021
GROUP BY uid ORDER BY total_spent DESC LIMIT 10;

-- 4. For each city find the most profitable clinic for a given month
WITH profit_data AS (
    SELECT c.city,cs.cid,SUM(cs.amount) - COALESCE(SUM(e.amount),0) AS profit FROM clinics c
    JOIN clinic_sales cs ON c.cid = cs.cid
    LEFT JOIN expenses e ON c.cid = e.cid
    WHERE MONTH(cs.datetime) = 9 AND YEAR(cs.datetime) = 2021
    GROUP BY c.city, cs.cid)
SELECT * FROM (SELECT *,
        RANK() OVER (PARTITION BY city ORDER BY profit DESC) AS rnk
        FROM profit_data) t
WHERE rnk = 1;

-- 5. For each state find the second least profitable clinic for a given month
WITH profit_data AS (
    SELECT c.state,cs.cid,SUM(cs.amount) - COALESCE(SUM(e.amount),0) AS profit FROM clinics c
    JOIN clinic_sales cs ON c.cid = cs.cid
    LEFT JOIN expenses e ON c.cid = e.cid
    WHERE MONTH(cs.datetime) = 9 AND YEAR(cs.datetime) = 2021
    GROUP BY c.state, cs.cid)
SELECT * FROM (SELECT *,
        RANK() OVER (PARTITION BY state ORDER BY profit ASC) AS rnk
		FROM profit_data) t
WHERE rnk = 2;