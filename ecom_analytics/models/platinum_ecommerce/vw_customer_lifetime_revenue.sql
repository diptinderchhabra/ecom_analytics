--user_level_LTV,first_order_date, total_orders
SELECT 
a.full_name AS Customer_Name,
CASE WHEN SUM(b.total_amount) > 10000 THEN 'Elite'
WHEN SUM(b.total_amount) BETWEEN 1000 AND 10000 THEN 'Medium'
WHEN SUM(b.total_amount) < 1000 THEN 'Low'
END AS User_Level,
MIN(b.order_date) AS first_order_date,
COUNT(b.order_id) AS total_orders
FROM 
{{ref('dim_customer')}} a, {{ref('fact_orders')}} b 
WHERE a.user_id = b.user_id
GROUP by a.full_name
ORDER BY COUNT(b.order_id) desc