SELECT
  event_date,
  users,
  total_revenue,
  transaction_count,
  
  ROUND(total_revenue / NULLIF(users, 0), 2) AS ARPU,
  ROUND(total_revenue / NULLIF(transaction_count, 0), 2) AS AOV

FROM `ecom_analysis.daily_summary`
ORDER BY event_date DESC;