-- Sales Performance Dashboard Analysis
-- Table assumption: superstore
-- Column naming assumption follows the Python notebook normalization:
-- order_id, order_date, ship_date, customer_id, customer_name, segment,
-- region, category, sub_category, product_name, sales, quantity, discount, profit

-- 1. Overall KPI summary
SELECT
    ROUND(SUM(sales), 2) AS total_revenue,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(SUM(profit) / NULLIF(SUM(sales), 0), 4) AS overall_profit_margin,
    COUNT(DISTINCT order_id) AS total_orders,
    COUNT(DISTINCT customer_id) AS total_customers,
    ROUND(SUM(sales) / NULLIF(COUNT(DISTINCT order_id), 0), 2) AS average_order_value,
    ROUND(SUM(profit) / NULLIF(COUNT(DISTINCT order_id), 0), 2) AS average_profit_per_order
FROM superstore;

-- 2. Monthly revenue and profit trend
SELECT
    strftime('%Y-%m', order_date) AS month_year,
    ROUND(SUM(sales), 2) AS revenue,
    ROUND(SUM(profit), 2) AS profit,
    ROUND(SUM(profit) / NULLIF(SUM(sales), 0), 4) AS profit_margin,
    COUNT(DISTINCT order_id) AS total_orders
FROM superstore
GROUP BY strftime('%Y-%m', order_date)
ORDER BY month_year;

-- 3. Category performance
SELECT
    category,
    ROUND(SUM(sales), 2) AS revenue,
    ROUND(SUM(profit), 2) AS profit,
    ROUND(SUM(profit) / NULLIF(SUM(sales), 0), 4) AS profit_margin,
    COUNT(DISTINCT order_id) AS total_orders
FROM superstore
GROUP BY category
ORDER BY revenue DESC;

-- 4. Sub-category performance
SELECT
    category,
    sub_category,
    ROUND(SUM(sales), 2) AS revenue,
    ROUND(SUM(profit), 2) AS profit,
    ROUND(SUM(profit) / NULLIF(SUM(sales), 0), 4) AS profit_margin,
    SUM(quantity) AS total_quantity
FROM superstore
GROUP BY category, sub_category
ORDER BY revenue DESC;

-- 5. Regional performance
SELECT
    region,
    ROUND(SUM(sales), 2) AS revenue,
    ROUND(SUM(profit), 2) AS profit,
    ROUND(SUM(profit) / NULLIF(SUM(sales), 0), 4) AS profit_margin,
    COUNT(DISTINCT order_id) AS total_orders,
    COUNT(DISTINCT customer_id) AS total_customers
FROM superstore
GROUP BY region
ORDER BY revenue DESC;

-- 6. Customer segment performance
SELECT
    segment,
    ROUND(SUM(sales), 2) AS revenue,
    ROUND(SUM(profit), 2) AS profit,
    ROUND(SUM(profit) / NULLIF(SUM(sales), 0), 4) AS profit_margin,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(sales) / NULLIF(COUNT(DISTINCT order_id), 0), 2) AS average_order_value
FROM superstore
GROUP BY segment
ORDER BY revenue DESC;

-- 7. Top 10 products by revenue
SELECT
    product_name,
    category,
    sub_category,
    ROUND(SUM(sales), 2) AS revenue,
    ROUND(SUM(profit), 2) AS profit,
    ROUND(SUM(profit) / NULLIF(SUM(sales), 0), 4) AS profit_margin,
    SUM(quantity) AS total_quantity
FROM superstore
GROUP BY product_name, category, sub_category
ORDER BY revenue DESC
LIMIT 10;

-- 8. Bottom 10 products by revenue
SELECT
    product_name,
    category,
    sub_category,
    ROUND(SUM(sales), 2) AS revenue,
    ROUND(SUM(profit), 2) AS profit,
    SUM(quantity) AS total_quantity
FROM superstore
GROUP BY product_name, category, sub_category
ORDER BY revenue ASC
LIMIT 10;

-- 9. Top 10 products by profit
SELECT
    product_name,
    category,
    sub_category,
    ROUND(SUM(sales), 2) AS revenue,
    ROUND(SUM(profit), 2) AS profit,
    ROUND(SUM(profit) / NULLIF(SUM(sales), 0), 4) AS profit_margin
FROM superstore
GROUP BY product_name, category, sub_category
ORDER BY profit DESC
LIMIT 10;

-- 10. Products with high sales but low or negative profit
WITH product_performance AS (
    SELECT
        product_name,
        category,
        sub_category,
        ROUND(SUM(sales), 2) AS revenue,
        ROUND(SUM(profit), 2) AS profit,
        ROUND(SUM(profit) / NULLIF(SUM(sales), 0), 4) AS profit_margin
    FROM superstore
    GROUP BY product_name, category, sub_category
),
ranked_products AS (
    SELECT
        product_name,
        category,
        sub_category,
        revenue,
        profit,
        profit_margin,
        NTILE(4) OVER (ORDER BY revenue) AS revenue_quartile
    FROM product_performance
)
SELECT
    product_name,
    category,
    sub_category,
    revenue,
    profit,
    profit_margin
FROM ranked_products
WHERE revenue_quartile = 4
  AND profit <= 0
ORDER BY revenue DESC;

-- 11. Discount impact by sub-category
SELECT
    category,
    sub_category,
    ROUND(AVG(discount), 4) AS average_discount,
    ROUND(SUM(sales), 2) AS revenue,
    ROUND(SUM(profit), 2) AS profit,
    ROUND(SUM(profit) / NULLIF(SUM(sales), 0), 4) AS profit_margin
FROM superstore
GROUP BY category, sub_category
ORDER BY average_discount DESC, profit_margin ASC;
