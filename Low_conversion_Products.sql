SELECT
  item_name,
  item_category,
  item_brand,
  view_users,
  purchase_users,
  ROUND(purchase_users / NULLIF(view_users, 0) * 100, 2) AS view_to_purchase_rate,
  total_quantity_sold,
  total_item_revenue
FROM `ecom_analysis.top_products`
ORDER BY view_to_purchase_rate ASC