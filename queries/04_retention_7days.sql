with base_events as (
  select user_pseudo_id,
  date(timestamp_micros(event_timestamp)) as event_date
  from `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`
  where _TABLE_SUFFIX BETWEEN '20201101' AND '20201128'
),

first_seen as (
  select user_pseudo_id,
         min(event_date) as first_date
  from base_events
  group by user_pseudo_id
),

returns as (
  select f.user_pseudo_id,
         f.first_date,
         max(b.event_date between date_add(f.first_date, interval 1 day) and date_add(f.first_date, interval 7 day)) as returned_7d
  from first_seen f
  join base_events b using (user_pseudo_id)
  group by f.user_pseudo_id, f.first_date
)

select
  count(*) as cohort_size,
  countif(returned_7d) / count(*) as retention_7d
from returns;