# Final Business Insights & Recommendations — Olist E-Commerce Analytics

## 1. Executive Summary
This project analyzes the **Olist Brazilian E-Commerce dataset** (99,441 total orders across 9 relational tables) end-to-end using **MySQL**, **Python (Pandas, Matplotlib, Seaborn, SciPy)**, and a **5-page Power BI dashboard**. All key delivery and fulfillment metrics were cross-validated between Python, MySQL, and Power BI.

* **Delivered Orders:** 96,478 (96,470 valid delivered records with complete timestamps)
* **Average Delivery Time:** 12.56 days (min: 0.53 days | max: 209.63 days)
* **Late Deliveries:** 6,534 orders (**6.77%** late delivery rate)
* **Negative Delivery Days:** 0 (after date/timestamp correction and audit)

---

## 2. Key Business Findings
1. **Low Customer Retention (~3% Repeat Rate):** Roughly 96.5%–97% of customers are single-time buyers. Repeat customers average around **104.77 days** between consecutive orders.
2. **Regional Concentration:** Customer demand is heavily concentrated in Brazil's Southeast region (led by **SP — São Paulo**, RJ, and MG), while remote North/Northeast states experience higher delivery times and late rates.
3. **Delivery Timeliness Drives Ratings:** Statistical testing (**Mann-Whitney U test**) confirms a significant difference in review scores between **On-Time/Early** deliveries and **Late** deliveries. Late orders cause a sharp drop in customer satisfaction.
4. **Shipping Cost Drivers:** Correlation and simple linear regression show that **product weight (`product_weight_g`)** and **volume** are strong drivers of `freight_value`, alongside a moderate positive relationship with product price.
5. **Transaction Outliers:** Product price, payment value, and delivery duration are all right-skewed distributions with high-value orders and extreme delivery delays identified via the IQR method.

---

## 3. Core Business Problems
* Heavy reliance on new customer acquisition due to a **~3% repeat purchase rate**.
* Regional logistics bottlenecks causing **6.77% late deliveries** and extreme delivery outliers.
* High freight-to-price ratio on bulky or lower-priced items affecting checkout conversion.
* Revenue concentration in a limited set of states and top product categories.

---

## 4. Actionable Recommendations
| Priority | Business Area | Recommended Action | Expected Impact |
| :--- | :--- | :--- | :--- |
| **High** | Customer Retention | Launch loyalty points and **30–60 day post-purchase coupon campaigns** to shorten the ~104.77-day repeat cycle. | Lift repeat purchase rate from ~3% toward **8%–10%**. |
| **High** | Logistics & SLA | Enforce stricter dispatch SLAs for sellers with high late-delivery rates and partner with regional hubs in North/Northeast states. | Reduce late delivery rate below **4%** and improve average review scores. |
| **Medium** | Pricing & Freight | Introduce minimum cart value free-shipping thresholds and category bundle offers to offset freight cost shock. | Increase Average Order Value (AOV) and checkout conversion. |
| **Medium** | Market Expansion | Run targeted regional promotions in high-potential states outside SP/RJ/MG. | Diversify revenue base and reduce regional dependency. |