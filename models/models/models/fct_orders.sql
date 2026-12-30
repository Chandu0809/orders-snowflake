{{ config(materialized='incremental', unique_key='order_id') }}

select order_id, customer_id, order_date, amount, loaded_at
from {{ source('raw', 'orders') }}
{% if is_incremental() %}
where loaded_at > (select max(loaded_at) from {{ this }})
{% endif %}
