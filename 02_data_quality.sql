USE Olist;

-- 1. Order status ka breakup-- 
SELECT order_status, COUNT(*) total FROM orders
GROUP BY order_status ORDER BY total DESC;

-- 2. Kitni dates missing hain
SELECT SUM(order_approved_at is null) no_approve,
SUM(order_delivered_carrier_date IS NULL)no_delivered,
SUM(order_delivered_customer_date IS NULL)no_delivered FROM orders;

-- 3. Galat ya adhoori dates
SELECT SUM(order_delivered_customer_date < order_purchase_timestamp) delivered_before_purchase,
       SUM(order_status='delivered' AND order_delivered_customer_date IS NULL) delivered_no_date
FROM orders;

-- 4. Ek order par ek se zyada review
SELECT order_id,COUNT(*) C FROM order_reviews
GROUP BY order_id 
HAVING C> 1;

-- 5. Bina items wale orders
SELECT o.order_status,COUNT(*) TOTAL
FROM orders o 
LEFT JOIN order_items i ON o.order_id=i.order_id
where i.order_id is null
GROUP BY o.order_status;



