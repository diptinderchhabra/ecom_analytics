{% snapshot customer_snapshot %}
	{{
	config(
		schema = 'snapshot',
		unique_key = 'user_id',
		strategy = 'check',
		check_cols = ['full_name','email','city','country'],
		invalidate_hard_deletes =False
		)
	}}

SELECT
user_id, 
full_name, 
email,
city, 
country,
created_at, 
updated_at
FROM
{{ref('silver_users')}}

{% endsnapshot %}