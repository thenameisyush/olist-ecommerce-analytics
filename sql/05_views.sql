-- 1. Monthly KPI Executive View
CREATE OR REPLACE VIEW vw_monthly_kpi_dashboard AS
SELECT
    DATE_FORMAT(order_purchase_timestamp, '%Y-%m-01') AS order_month,
    YEAR(order_purchase_timestamp) AS order_year,
    QUARTER(order_purchase_timestamp) AS order_quarter,
    COUNT(DISTINCT order_id) AS delivered_orders,
    COUNT(DISTINCT customer_unique_id) AS unique_customers,
    ROUND(SUM(total_price), 2) AS total_product_sales,
    ROUND(SUM(total_freight), 2) AS total_freight,
    ROUND(SUM(total_order_item_value), 2) AS combined_sales,
    ROUND(SUM(total_order_item_value) / NULLIF(COUNT(DISTINCT order_id), 0), 2) AS aov,
    ROUND(AVG(avg_review_score), 2) AS avg_review_score,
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
GROUP BY
    DATE_FORMAT(order_purchase_timestamp, '%Y-%m-01'),
    YEAR(order_purchase_timestamp),
    QUARTER(order_purchase_timestamp);

-- 2. Category Performance View
CREATE OR REPLACE VIEW vw_category_performance AS
SELECT
    COALESCE(product_category_name_english, 'Unknown') AS category_name,
    COUNT(DISTINCT order_id) AS total_orders,
    COUNT(order_item_id) AS units_sold,
    ROUND(SUM(price), 2) AS total_product_sales,
    ROUND(SUM(freight_value), 2) AS total_freight,
    ROUND(AVG(price), 2) AS avg_selling_price,
    ROUND(SUM(freight_value) * 100.0 / NULLIF(SUM(price), 0), 2) AS freight_to_sales_pct
FROM item_level_analytics
WHERE order_status = 'delivered'
GROUP BY COALESCE(product_category_name_english, 'Unknown');

-- 3. Seller Scorecard View
CREATE OR REPLACE VIEW vw_seller_scorecard AS
SELECT
    seller_id,
    seller_state,
    COUNT(DISTINCT order_id) AS delivered_orders,
    COUNT(order_item_id) AS units_sold,
    ROUND(SUM(price), 2) AS total_sales,
    ROUND(AVG(price), 2) AS avg_item_price,
    ROUND(
        COUNT(DISTINCT CASE
            WHEN DATE(order_delivered_customer_date) > DATE(order_estimated_delivery_date) THEN order_id
        END) * 100.0 / NULLIF(COUNT(DISTINCT order_id), 0),
        2
    ) AS late_delivery_rate_pct
FROM item_level_analytics
WHERE order_status = 'delivered'
  AND order_delivered_customer_date IS NOT NULL
  AND order_estimated_delivery_date IS NOT NULL
GROUP BY seller_id, seller_state;