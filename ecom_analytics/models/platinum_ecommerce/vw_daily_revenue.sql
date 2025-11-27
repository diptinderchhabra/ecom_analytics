select 
order_date AS order_date,
SUM(total_amount) AS daily_revenue, 
COUNT(order_id) AS orders,
SUM(total_amount)/COUNT(order_id) AS avg_order_value
from {{ref('fact_orders')}}
GROUP BY order_date