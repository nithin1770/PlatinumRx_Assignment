USE CLINIC_QUERIES;
-- 1. Find the revenue we got from each sales channel in a given year 
SELECT 
    sales_channel,
    SUM(amount) AS total_revenue
FROM clinic_sales
WHERE YEAR(datetime) = 2021
GROUP BY sales_channel
ORDER BY total_revenue DESC;
--2. Find top 10 the most valuable customers for a given year 
SELECT 
    c.uid,
    c.name,
    c.mobile,
    SUM(cs.amount) AS total_spent
FROM customer c
JOIN clinic_sales cs ON c.uid = cs.uid
WHERE YEAR(cs.datetime) = 2021
GROUP BY c.uid, c.name, c.mobile
ORDER BY total_spent DESC
LIMIT 10;

--3. Find month wise revenue, expense, profit , status (profitable / not-profitable) for a given year 

-- Step 1: Get monthly revenue
SELECT 
    MONTH(datetime) AS month,
    SUM(amount) AS revenue
FROM clinic_sales
WHERE YEAR(datetime) = 2021
GROUP BY MONTH(datetime);

-- Step 2: Get monthly expenses
SELECT 
    MONTH(datetime) AS month,
    SUM(amount) AS expense
FROM expenses
WHERE YEAR(datetime) = 2021
GROUP BY MONTH(datetime);

-- Step 3: Combine (manually)
SELECT 
    r.month,
    r.revenue,
    IFNULL(e.expense, 0) AS expense,
    r.revenue - IFNULL(e.expense, 0) AS profit,
    CASE 
        WHEN r.revenue - IFNULL(e.expense, 0) > 0 
        THEN 'Profitable' 
        ELSE 'Not Profitable' 
    END AS status
FROM (
    SELECT MONTH(datetime) AS month, SUM(amount) AS revenue
    FROM clinic_sales
    WHERE YEAR(datetime) = 2021
    GROUP BY MONTH(datetime)
) r
LEFT JOIN (
    SELECT MONTH(datetime) AS month, SUM(amount) AS expense
    FROM expenses
    WHERE YEAR(datetime) = 2021
    GROUP BY MONTH(datetime)
) e ON r.month = e.month
ORDER BY r.month;
--4. For each city find the most profitable clinic for a given month 

SELECT 
    cl.city,
    cl.clinic_name,
    SUM(cs.amount) - IFNULL(SUM(e.amount), 0) AS profit
FROM clinics cl
LEFT JOIN clinic_sales cs ON cl.cid = cs.cid 
    AND MONTH(cs.datetime) = 9 AND YEAR(cs.datetime) = 2021
LEFT JOIN expenses e ON cl.cid = e.cid 
    AND MONTH(e.datetime) = 9 AND YEAR(e.datetime) = 2021
GROUP BY cl.city, cl.clinic_name
ORDER BY cl.city, profit DESC;

--5. For each state find the second least profitable clinic for a given month

-- For a specific month (e.g., September 2021)
SELECT 
    cl.state,
    cl.clinic_name,
    SUM(cs.amount) - IFNULL(SUM(e.amount), 0) AS profit
FROM clinics cl
LEFT JOIN clinic_sales cs ON cl.cid = cs.cid 
    AND MONTH(cs.datetime) = 9 AND YEAR(cs.datetime) = 2021
LEFT JOIN expenses e ON cl.cid = e.cid 
    AND MONTH(e.datetime) = 9 AND YEAR(e.datetime) = 2021
GROUP BY cl.state, cl.clinic_name
ORDER BY cl.state, profit ASC;

