with decline_month as (
    select 
    year (s.order_date) as order_year,
    month(s.order_date) as order_month,
    FORMAT(s.order_date, 'yyyy-MM') AS year_month,
    CAST(sum(s.quantity * p.unit_price_usd) AS DECIMAL(18, 2)) AS line_sales
   from retails.sales as s
   join retails.products as p
   on p.product_key = s.product_key
   WHERE s.order_date IS NOT NULL
    GROUP BY
        YEAR(s.order_date),
        MONTH(s.order_date),
        FORMAT(s.order_date, 'yyyy-MM')
)
SELECT
    order_year,
    order_month,
    year_month,
    line_sales as total_revenue
FROM decline_month
ORDER BY order_year, order_month;