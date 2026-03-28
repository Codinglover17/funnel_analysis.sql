-- ============================================
-- Project: Funnel Analysis using SQL
-- Tool: SQL Server (SSMS)
-- Description: Analyze user conversion, retention, and drop-off
-- ============================================

-- Step 1: Total Customers (Top of Funnel)

SELECT COUNT(*) AS total_customers
FROM sales.customers;


-- Step 2: Customers Who Purchased

SELECT COUNT(DISTINCT customerid) AS purchasing_customers
FROM sales.orders;


-- Step 3: Repeat Customers (Retention)

SELECT COUNT(*) AS repeat_customers
FROM
(
    SELECT customerid
    FROM sales.orders
    GROUP BY customerid
    HAVING COUNT(orderid) > 1
) t;


-- Step 4: Conversion Rate & Retention Rate

WITH total_customers AS (
    SELECT COUNT(*) AS total_customers
    FROM sales.customers
),

purchasing_customers AS (
    SELECT COUNT(DISTINCT customerid) AS purchasing_customers
    FROM sales.orders
),

repeat_customers AS (
    SELECT COUNT(*) AS repeat_customers
    FROM
    (
        SELECT customerid
        FROM sales.orders
        GROUP BY customerid
        HAVING COUNT(orderid) > 1
    ) t
)

SELECT 
    tc.total_customers,
    pc.purchasing_customers,
    rc.repeat_customers,

    (pc.purchasing_customers * 100.0 / tc.total_customers) AS conversion_rate,

    (rc.repeat_customers * 100.0 / pc.purchasing_customers) AS retention_rate

FROM total_customers tc
CROSS JOIN purchasing_customers pc
CROSS JOIN repeat_customers rc;


-- Step 5: Drop-Off Analysis

WITH total_customers AS (
    SELECT COUNT(*) AS total_customers FROM sales.customers
),

purchasing_customers AS (
    SELECT COUNT(DISTINCT customerid) AS purchasing_customers FROM sales.orders
)

SELECT 
    (tc.total_customers - pc.purchasing_customers) AS drop_off_users
FROM total_customers tc
CROSS JOIN purchasing_customers pc;


-- Step 6: Identify High-Value Customers

SELECT 
    customerid,
    COUNT(orderid) AS total_orders
FROM sales.orders
GROUP BY customerid
ORDER BY total_orders DESC;
