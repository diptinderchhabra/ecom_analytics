select 
b.product_name AS product_name,
SUM(a.quantity) AS quantity
from {{ref('fact_order_items')}} a, {{ref('dim_product')}} b
WHERE a.product_id = b.product_id
GROUP BY b.product_name
ORDER BY SUM(a.quantity) desc
--by revenue and units