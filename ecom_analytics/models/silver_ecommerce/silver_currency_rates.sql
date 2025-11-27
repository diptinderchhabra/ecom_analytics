SELECT
CURRENCY AS CURRENCY,
RATE_TO_USD AS RATE_TO_USD
FROM {{source('ecommerce','currency_rates')}}