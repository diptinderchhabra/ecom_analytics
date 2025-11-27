--category level trends and growth rates 
select
a.category AS Category,
YEAR(c.order_date) AS Order_year,
SUM(b.quantity) AS Category_Qty,
SUM(b.line_amount) AS Category_Amount
FROM 
{{ref('dim_product')}} a, {{ref('fact_order_items')}} b, {{ref('fact_orders')}} c
WHERE a.product_id = b.product_id
AND b.order_id = c.order_id
GROUP by a.category,
YEAR(c.order_date)
ORDER BY a.category,
YEAR(c.order_date) desc