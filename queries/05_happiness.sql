with base_events as (
  select user_pseudo_id,
  event_name
  from `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`
  where _TABLE_SUFFIX between '20201101' and '20201128'
),

purchases_per_user as (
  select 
    user_pseudo_id,
    count(*) as purchase_count
  from base_events
  where event_name = 'purchase'
  group by user_pseudo_id
) 

select
  countif(purchase_count >= 2) as repeat_purchasers,
  count(*) as total_purchasers,
  countif(purchase_count >= 2) / count(*) as repeat_purchase_rate
from purchases_per_user;