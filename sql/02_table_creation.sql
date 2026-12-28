USE ecommerce_analytics;

SELECT COUNT(*) AS total_orders
FROM order_level_analytics;

SELECT COUNT(*) AS total_items
FROM item_level_analytics;

SELECT * FROM order_level_analytics
LIMIT 5;

SELECT * FROM item_level_analytics
LIMIT 5;