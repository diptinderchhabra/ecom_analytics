{{
  config(
    materialized = 'incremental',
    unique_key = ['order_item_id','order_id','product_id'],
    cluster_by = ['order_item_id'],  
    incremental_strategy = 'merge',
    incremental_predicates = [
      "oi_id > 400"
    ],
    on_schema_change = 'sync_all_columns'
  )
}}

select 
{{
generate_hash_key_args(['order_item_id','order_id','product_id', 'quantity','line_amount'])
}} as review_id,
 * 
from  {{ref('silver_order_items')}}
{% if is_incremental() %}
    {% if var("oi_id", False) %}
        where order_item_id > '{{ var("oi_id") }}'
    {% else %}
        where order_item_id > (select max(oi_id) from {{ this }})
    {% endif %}
{% endif %}