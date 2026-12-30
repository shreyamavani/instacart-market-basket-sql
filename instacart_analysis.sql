-- Instacart Market Basket Analysis (MySQL)
USE instacart_project;

-- Q1. Which departments sell the most, and which are reordered most?
SELECT d.department,
       COUNT(*) AS items_sold,
       ROUND(100 * AVG(oi.reordered), 1) AS reorder_pct
FROM order_items oi
JOIN products p ON p.product_id = oi.product_id
JOIN departments d ON d.department_id = p.department_id
GROUP BY d.department
ORDER BY items_sold DESC;

-- Q2. Which of the top 100 products are bought together?
WITH top_products AS (
  SELECT product_id
  FROM order_items
  GROUP BY product_id
  ORDER BY COUNT(*) DESC
  LIMIT 100
),
baskets AS (
  SELECT order_id, product_id
  FROM order_items
  WHERE product_id IN (SELECT product_id FROM top_products)
)
SELECT p1.product_name AS product_a,
       p2.product_name AS product_b,
       COUNT(*) AS orders_together
FROM baskets a
JOIN baskets b ON a.order_id = b.order_id AND a.product_id < b.product_id
JOIN products p1 ON p1.product_id = a.product_id
JOIN products p2 ON p2.product_id = b.product_id
GROUP BY p1.product_name, p2.product_name
ORDER BY orders_together DESC
LIMIT 10;

-- Q3. When are orders placed?
SELECT order_dow AS day_number,
       CASE
         WHEN order_hour_of_day BETWEEN 6 AND 11 THEN 'Morning'
         WHEN order_hour_of_day BETWEEN 12 AND 17 THEN 'Afternoon'
         WHEN order_hour_of_day BETWEEN 18 AND 22 THEN 'Evening'
         ELSE 'Night'
       END AS time_slot,
       COUNT(*) AS total_orders,
       RANK() OVER (ORDER BY COUNT(*) DESC) AS busy_rank
FROM orders
GROUP BY day_number, time_slot
ORDER BY busy_rank
LIMIT 10;

-- Q4. How much do loyal customers contribute?
WITH customers AS (
  SELECT user_id,
         MAX(order_number) AS total_orders,
         AVG(days_since_prior_order) AS avg_gap
  FROM orders
  GROUP BY user_id
),
segments AS (
  SELECT *,
    CASE
      WHEN total_orders >= 40 THEN 'Loyal (40+ orders)'
      WHEN total_orders >= 15 THEN 'Regular (15-39 orders)'
      ELSE 'Occasional (under 15)'
    END AS segment
  FROM customers
)
SELECT segment,
       COUNT(*) AS customers,
       ROUND(100 * COUNT(*) / SUM(COUNT(*)) OVER (), 1) AS customer_pct,
       ROUND(100 * SUM(total_orders) / SUM(SUM(total_orders)) OVER (), 1) AS order_pct,
       ROUND(AVG(avg_gap), 1) AS avg_days_between_orders
FROM segments
GROUP BY segment
ORDER BY customers DESC;
