USE olist;

-- Q1. Monthly revenue, AOV, growth
WITH m AS (
  SELECT DATE_FORMAT(o.order_date,'%Y-%m') ym,
         COUNT(DISTINCT o.order_id) orders, SUM(i.price) revenue
  FROM v_orders o JOIN v_order_items i USING (order_id)
  WHERE o.order_status='delivered' GROUP BY ym)
SELECT ym, orders, revenue, ROUND(revenue/orders,2) aov,
       ROUND(100*(revenue - LAG(revenue) OVER (ORDER BY ym))
             / LAG(revenue) OVER (ORDER BY ym),1) mom_pct
FROM m ORDER BY ym;

-- Q2. Top 10 categories
SELECT p.category, COUNT(*) units, SUM(i.price) revenue
FROM v_order_items i
JOIN v_orders o USING (order_id)
JOIN v_products p USING (product_id)
WHERE o.order_status='delivered'
GROUP BY p.category ORDER BY revenue DESC LIMIT 10;

-- Q3. State-wise late delivery
SELECT customer_state, COUNT(*) orders,
       ROUND(100*AVG(is_late),1) late_pct,
       ROUND(AVG(delivery_days),1) avg_days
FROM v_orders WHERE order_status='delivered'
GROUP BY customer_state HAVING orders >= 100
ORDER BY late_pct DESC;

-- Q4. Late delivery ka review par asar
SELECT CASE WHEN is_late=1 THEN 'Late' ELSE 'On time' END delivery,
       COUNT(*) orders, ROUND(AVG(review_score),2) avg_review,
       ROUND(100*AVG(review_score<=2),1) bad_review_pct
FROM v_orders
WHERE order_status='delivered' AND is_late IS NOT NULL
GROUP BY delivery;

-- Q5. Repeat customers
WITH c AS (
  SELECT customer_unique_id, COUNT(*) n FROM v_orders
  WHERE order_status='delivered' GROUP BY customer_unique_id)
SELECT COUNT(*) customers, SUM(n>1) repeat_customers,
       ROUND(100*AVG(n>1),2) repeat_pct
FROM c;

-- Q6. RFM segmentation
WITH base AS (
  SELECT o.customer_unique_id, MAX(o.order_date) last_order,
         COUNT(DISTINCT o.order_id) frequency, SUM(i.price) monetary
  FROM v_orders o JOIN v_order_items i USING (order_id)
  WHERE o.order_status='delivered' GROUP BY o.customer_unique_id),
s AS (
  SELECT *, NTILE(5) OVER (ORDER BY last_order) r,
            NTILE(5) OVER (ORDER BY monetary) m
  FROM base)
SELECT CASE WHEN frequency>1 AND r>=4 THEN 'Loyal'
            WHEN r>=4 AND m>=4 THEN 'New high value'
            WHEN r<=2 AND m>=4 THEN 'At risk high value'
            WHEN r<=2 THEN 'Lost'
            ELSE 'Regular' END segment,
       COUNT(*) customers, SUM(monetary) revenue
FROM s GROUP BY segment ORDER BY revenue DESC;

-- Q7. Problem sellers
WITH so AS (
  SELECT seller_id, order_id, SUM(price) revenue
  FROM v_order_items GROUP BY seller_id, order_id)
SELECT so.seller_id, COUNT(*) orders, SUM(so.revenue) revenue,
       ROUND(100*AVG(o.is_late),1) late_pct,
       ROUND(AVG(o.review_score),2) avg_review
FROM so JOIN v_orders o USING (order_id)
WHERE o.order_status='delivered'
GROUP BY so.seller_id HAVING orders >= 30
ORDER BY late_pct DESC LIMIT 20;

-- Q8. Payment mix
SELECT payment_type, COUNT(*) txns, SUM(payment_value) value,
       ROUND(100*SUM(payment_value)/SUM(SUM(payment_value)) OVER (),1) share_pct,
       ROUND(AVG(payment_installments),1) avg_installments
FROM v_payments
GROUP BY payment_type ORDER BY value DESC;