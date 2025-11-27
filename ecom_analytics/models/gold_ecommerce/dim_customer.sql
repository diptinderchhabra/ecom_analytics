SELECT
    user_id AS user_id,
    concat(first_name,'_',last_name) AS full_name,
    email AS email,
    city AS city,
    country AS country
FROM
    {{ ref('silver_users') }} 