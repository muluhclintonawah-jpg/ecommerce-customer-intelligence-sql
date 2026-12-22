-- E-COMMERCE CUSTOMER INTELLIGENCE
-- SQL Business Performance Analysis

-- 1. Dataset overview
SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT Invoice) AS total_invoices,
    COUNT(DISTINCT "Customer ID") AS identifiable_customers,
    COUNT(DISTINCT Country) AS countries
FROM sales;


-- 2. Overall revenue
SELECT
    ROUND(SUM(Revenue), 2) AS total_revenue,
    ROUND(AVG(Revenue), 2) AS average_line_revenue
FROM sales;


-- 3. Average order value
SELECT
    ROUND(
        SUM(Revenue) / COUNT(DISTINCT Invoice),
        2
    ) AS average_order_value
FROM sales;


-- 4. Total units sold
SELECT
    SUM(Quantity) AS total_units_sold
FROM sales;


-- 5. Monthly revenue trend
SELECT
    YearMonth,
    ROUND(SUM(Revenue), 2) AS monthly_revenue,
    COUNT(DISTINCT Invoice) AS monthly_orders
FROM sales
GROUP BY YearMonth
ORDER BY YearMonth;


-- 6. Top 10 countries by revenue
SELECT
    Country,
    ROUND(SUM(Revenue), 2) AS total_revenue,
    COUNT(DISTINCT Invoice) AS total_orders
FROM sales
GROUP BY Country
ORDER BY total_revenue DESC
LIMIT 10;


-- 7. Top 10 products by revenue
SELECT
    Description,
    ROUND(SUM(Revenue), 2) AS total_revenue,
    SUM(Quantity) AS units_sold
FROM sales
GROUP BY Description
ORDER BY total_revenue DESC
LIMIT 10;


-- 8. Repeat versus one-time customers
WITH customer_orders AS (
    SELECT
        "Customer ID",
        COUNT(DISTINCT Invoice) AS order_count
    FROM sales
    WHERE "Customer ID" IS NOT NULL
    GROUP BY "Customer ID"
)
SELECT
    CASE
        WHEN order_count > 1 THEN 'Repeat Customer'
        ELSE 'One-time Customer'
    END AS customer_segment,
    COUNT(*) AS customer_count
FROM customer_orders
GROUP BY customer_segment;


-- 9. Customer retention rate
WITH customer_orders AS (
    SELECT
        "Customer ID",
        COUNT(DISTINCT Invoice) AS order_count
    FROM sales
    WHERE "Customer ID" IS NOT NULL
    GROUP BY "Customer ID"
)
SELECT
    COUNT(*) AS identifiable_customers,
    SUM(CASE WHEN order_count > 1 THEN 1 ELSE 0 END) AS repeat_customers,
    ROUND(
        100.0 * SUM(CASE WHEN order_count > 1 THEN 1 ELSE 0 END)
        / COUNT(*),
        2
    ) AS repeat_customer_rate
FROM customer_orders;


-- 10. Top 10 customers by revenue
SELECT
    "Customer ID",
    ROUND(SUM(Revenue), 2) AS customer_revenue,
    COUNT(DISTINCT Invoice) AS total_orders
FROM sales
WHERE "Customer ID" IS NOT NULL
GROUP BY "Customer ID"
ORDER BY customer_revenue DESC
LIMIT 10;