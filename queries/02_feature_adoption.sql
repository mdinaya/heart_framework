with base_events as (
  select user_pseudo_id,
  event_name
  from `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`
  where _TABLE_SUFFIX BETWEEN '20201101' AND '20201128'
)

-- adoption - amount of people that used a key feature
-- here the key feature if user engages with product detail pages
select 
count(distinct if(event_name='view_item', user_pseudo_id, null))
      / count(distinct(user_pseudo_id)) as view_item_adoption_rate
from base_events;