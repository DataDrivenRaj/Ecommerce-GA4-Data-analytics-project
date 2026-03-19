SELECT
  event_date,
  
  COUNT(DISTINCT CASE WHEN event_name = 'view_item'   THEN user_pseudo_id END) AS view_item_users,
  COUNT(DISTINCT CASE WHEN event_name = 'add_to_cart' THEN user_pseudo_id END) AS add_to_cart_users,
  COUNT(DISTINCT CASE WHEN event_name = 'begin_checkout' THEN user_pseudo_id END) AS begin_checkout_users,
  COUNT(DISTINCT CASE WHEN event_name = 'purchase'    THEN user_pseudo_id END) AS purchase_users,
  
  SUM(CASE WHEN event_name = 'purchase' THEN purchase_revenue ELSE 0 END) AS total_revenue,
  SUM(CASE WHEN event_name = 'purchase' THEN 1 ELSE 0 END) AS total_transactions

FROM `ecom_analysis.base_events`
GROUP BY event_date
ORDER BY event_date DESC;