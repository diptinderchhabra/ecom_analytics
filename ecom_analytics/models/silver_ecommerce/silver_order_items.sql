SELECT
order_item_id AS order_item_id,
order_id AS order_id,
product_id AS product_id,
quantity AS quantity,
line_amount AS line_amount
FROM {{source('ecommerce','order_items')}}