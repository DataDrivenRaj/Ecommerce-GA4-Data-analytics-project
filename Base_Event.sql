SELECT
  event_date,
  event_timestamp,
  event_name,
  user_pseudo_id,
  device.category AS device_category,
  geo.country as country,
  traffic_source.source,
  traffic_source.medium,
  traffic_source.name AS campaign,
  ecommerce.purchase_revenue,
  ecommerce.transaction_id,
  (SELECT value.int_value FROM UNNEST(event_params) WHERE key = 'ga_session_id') AS session_id
FROM `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`
WHERE _TABLE_SUFFIX BETWEEN '20201101' AND '20210131'
  AND event_name IN ('session_start', 'page_view', 'view_item', 'add_to_cart', 'begin_checkout', 'purchase')