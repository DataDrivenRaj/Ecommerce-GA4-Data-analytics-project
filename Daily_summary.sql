 SELECT
  event_date,
  device_category,               -- already flat from base_events
  country,                       -- already flat from base_events
  COALESCE(source, '(direct)') AS source,
  COALESCE(medium, '(none)') AS medium,
  COALESCE(campaign, '(not set)') AS campaign,
  
  COUNT(DISTINCT CONCAT(user_pseudo_id, session_id)) AS sessions,
  COUNT(DISTINCT user_pseudo_id) AS users,
  
  SUM(CASE WHEN event_name = 'session_start' THEN 1 ELSE 0 END) AS session_starts,
  SUM(CASE WHEN event_name = 'page_view' THEN 1 ELSE 0 END) AS pageviews,
  SUM(CASE WHEN event_name = 'view_item' THEN 1 ELSE 0 END) AS item_views,
  SUM(CASE WHEN event_name = 'add_to_cart' THEN 1 ELSE 0 END) AS add_to_carts,
  SUM(CASE WHEN event_name = 'begin_checkout' THEN 1 ELSE 0 END) AS begin_checkouts,
  SUM(CASE WHEN event_name = 'purchase' THEN 1 ELSE 0 END) AS purchases,
  
  SUM(CASE WHEN event_name = 'purchase' THEN purchase_revenue ELSE 0 END) AS total_revenue,
  SUM(CASE WHEN event_name = 'purchase' THEN 1 ELSE 0 END) AS transaction_count

FROM `ecom_analysis.base_events`
GROUP BY event_date, device_category, country, source, medium, campaign
ORDER BY event_date DESC