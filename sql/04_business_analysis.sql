SELECT
    DATE_FORMAT(order_purchase_timestamp, '%Y-%m-01') AS order_month,
    COUNT(DISTINCT order_id) AS delivered_orders,
    COUNT(DISTINCT customer_unique_id) AS unique_customers,
    ROUND(SUM(total_order_item_value), 2) AS total_sales,
    ROUND(SUM(total_order_item_value) / NULLIF(COUNT(DISTINCT order_id), 0), 2) AS aov,
    ROUND(
        COUNT(DISTINCT CASE
            WHEN DATE(order_delivered_customer_date) > DATE(order_estimated_delivery_date) THEN order_id
        END) * 100.0 / NULLIF(COUNT(DISTINCT order_id), 0),
        2
    ) AS late_delivery_rate_pct
FROM order_level_analytics
WHERE order_status = 'delivered'
  AND order_delivered_customer_date IS NOT NULL
  AND order_estimated_delivery_date IS NOT NULL
GROUP BY DATE_FORMAT(order_purchase_timestamp, '%Y-%m-01')
ORDER BY order_month;