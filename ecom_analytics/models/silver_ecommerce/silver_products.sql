SELECT
product_id AS product_id,
product_name AS product_name,
category AS category,
price AS price
FROM {{source('ecommerce','products')}}
GROUP BY product_id ,product_name, category ,price