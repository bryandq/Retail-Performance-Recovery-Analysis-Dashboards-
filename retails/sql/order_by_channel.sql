with order_trend_channel as (
    select 
    year (s.order_date) as order_year,
    s.order_number, 
    case when s.delivery_date is not null then 'Online'
    else 'In Store'
    end as channel 
    from retails.sales as s
    WHERE s.order_date IS NOT NULL
)
select 
order_year,
count(distinct case when channel = 'Online' then order_number end) as online_channel, 
count(distinct case when channel = 'In Store' then order_number end ) as in_store_channel,
count(distinct order_number) as total_orders
from order_trend_channel
GROUP BY order_year
ORDER BY order_year;
