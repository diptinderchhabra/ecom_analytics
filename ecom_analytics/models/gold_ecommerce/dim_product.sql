SELECT
a.product_id AS product_id,
a.product_name AS product_name,
a.category AS category,
a.price AS price,
a.price * b.rate_to_usd AS INR_price
FROM {{ref('silver_products')}} a inner join  {{ ref('silver_currency_rates') }} b
    on 1 =1
WHERE b.currency = 'INR'