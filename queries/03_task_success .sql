with base_events as (
  select user_pseudo_id,
  event_name
  from `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`
  where _TABLE_SUFFIX BETWEEN '20201101' AND '20201128'
),

-- task success
-- user completion: view item -> purchase
user_funnel as (
  select
  user_pseudo_id,
  max(event_name='view_item') as viewed,
  max(event_name='purchase') as purchased
  from base_events
  group by user_pseudo_id
)

select
countif(viewed) as viewed_users,
countif(purchased) as purchasing_users
from user_funnel;