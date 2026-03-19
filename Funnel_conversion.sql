SELECT
  event_date,
  view_item_users,
  add_to_cart_users,
  begin_checkout_users,
  purchase_users,
  
  ROUND(add_to_cart_users / NULLIF(view_item_users, 0) * 100, 2) AS view_to_cart_rate,
  ROUND(begin_checkout_users / NULLIF(add_to_cart_users, 0) * 100, 2) AS cart_to_checkout_rate,
  ROUND(purchase_users / NULLIF(begin_checkout_users, 0) * 100, 2) AS checkout_to_purchase_rate,
  ROUND(purchase_users / NULLIF(view_item_users, 0) * 100, 2) AS overall_conversion_rate

FROM `ecom_analysis.purchase_funnel_daily`
ORDER BY event_date DESC