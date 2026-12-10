WITH line_items AS (
    SELECT
        YEAR(s.order_date) AS order_year,
        s.order_number,
        s.customer_key,
        CAST(s.quantity * p.unit_price_usd AS DECIMAL(18, 2)) AS line_sales,
        CAST(s.quantity * (p.unit_price_usd - p.unit_cost_usd) AS DECIMAL(18, 2)) AS line_profit
    FROM retails.sales AS s
    JOIN retails.products AS p
        ON s.product_key = p.product_key
    WHERE s.order_date IS NOT NULL
)
SELECT
    order_year,
    SUM(line_sales) AS total_revenue,
    SUM(line_profit) AS gross_profit,
    CAST(100.0 * SUM(line_profit) / NULLIF(SUM(line_sales), 0) AS DECIMAL(6, 2)) AS profit_margin,
    COUNT(DISTINCT order_number) AS total_orders,
    CAST(1.0 * SUM(line_sales) / NULLIF(COUNT(DISTINCT order_number), 0) AS DECIMAL(12, 2)) AS aov,
    COUNT(DISTINCT customer_key) AS total_customers
FROM line_items
GROUP BY order_year
ORDER BY order_year;
