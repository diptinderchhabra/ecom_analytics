{{
  config(
    materialized = 'incremental',
    unique_key = ['order_id','user_id','order_date','total_amount'],
    cluster_by = ['ORDER_DATE'],  
    incremental_strategy = 'merge',
    incremental_predicates = [
      "DBT_INTERNAL_DEST.ORDER_DATE > dateadd(day, +1, '2025-11-05')"
    ],
    on_schema_change = 'sync_all_columns'
  )
}}

select 
{{
generate_hash_key_args(['order_id','user_id','order_date','total_amount'])
}} as fact_order_id,
 * 
from  {{ref('silver_orders')}}
{% if is_incremental() %}
    {% if var("start_date", False) and var("end_date", False) %}
        where ORDER_DATE >= '{{ var("start_date") }}'
        AND ORDER_DATE < '{{ var("end_date") }}'
    {% else %}
        where ORDER_DATE > (select max(ORDER_DATE) from {{ this }})
    {% endif %}
{% endif %}