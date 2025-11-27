{% snapshot product_snapshot %}
	{{
	config(
		schema = 'snapshot',
		unique_key = 'product_id',
		strategy = 'check',
		check_cols = ['product_name','category','price'],
		invalidate_hard_deletes =False
		)
	}}

SELECT
product_id, 
product_name, 
category,
price,
created_at, 
updated_at
FROM
{{ref('silver_products')}}

{% endsnapshot %}