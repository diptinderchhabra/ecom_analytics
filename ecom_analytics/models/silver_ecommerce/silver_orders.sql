SELECT
order_id AS order_id,
user_id AS user_id,
order_date AS order_date,
total_amount AS total_amount
FROM {{source('ecommerce','orders')}}
