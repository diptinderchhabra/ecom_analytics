SELECT
user_id AS user_id,
first_name AS first_name,
last_name AS last_name,
concat(first_name,'_',last_name) AS full_name,
email AS email,
city AS city,
country AS country
FROM {{source('ecommerce','users')}}
GROUP BY user_id ,first_name ,last_name,full_name ,email ,city , country