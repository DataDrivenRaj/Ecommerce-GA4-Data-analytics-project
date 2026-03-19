SELECT
  item.item_name,
  item.item_category,
  item.item_brand,
  
  COUNT(DISTINCT CASE WHEN event_name = 'view_item' THEN user_pseudo_id END) AS view_users,
  COUNT(DISTINCT CASE WHEN event_name = 'add_to_cart' THEN user_pseudo_id END) AS add_to_cart_users,
  COUNT(DISTINCT CASE WHEN event_name = 'purchase' THEN user_pseudo_id END) AS purchase_users,
  
  SUM(CASE WHEN event_name = 'purchase' THEN item.quantity ELSE 0 END) AS total_quantity_sold,
  SUM(CASE WHEN event_name = 'purchase' THEN item.price * item.quantity ELSE 0 END) AS total_item_revenue

FROM `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`,
  UNNEST(items) AS item    
WHERE _TABLE_SUFFIX BETWEEN '20201101' AND '20210131'
  AND event_name IN ('view_item', 'add_to_cart', 'purchase')
  AND item.item_name IS NOT NULL

GROUP BY item.item_name, item.item_category, item.item_brand
ORDER BY purchase_users DESC, total_item_revenue DESC
LIMIT 1000