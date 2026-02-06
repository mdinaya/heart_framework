with base_events as (
  select user_pseudo_id,
  event_name
  from `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`
  where _TABLE_SUFFIX BETWEEN '20201101' AND '20201128'
)

-- engagement - events per user
-- higher - deeper engagement
select count(*) / count(distinct user_pseudo_id) as avg_events_per_user
from base_events;







