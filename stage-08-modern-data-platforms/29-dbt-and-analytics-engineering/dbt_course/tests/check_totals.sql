select customer_id from {{ ref('customer_sales') }} where revenue <> 30 or revenue is null
union all
select -1 from {{ ref('customer_sales') }} having count(*) <> 2
