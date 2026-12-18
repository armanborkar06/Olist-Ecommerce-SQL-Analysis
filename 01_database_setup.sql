USE Olist;
SELECT 'customers' t, COUNT(*) total FROM customers
UNION ALL SELECT 'orders', COUNT(*) FROM orders
UNION ALL SELECT 'order_items', COUNT(*) FROM order_items
UNION ALL SELECT 'order_payments', COUNT(*) FROM order_payments
UNION ALL SELECT 'order_reviews', COUNT(*) FROM order_reviews
UNION ALL SELECT 'products', COUNT(*) FROM products
UNION ALL SELECT 'sellers', COUNT(*) FROM sellers
UNION ALL SELECT 'category_translation', COUNT(*) FROM category_translation
UNION ALL SELECT 'geolocation', COUNT(*) FROM geolocation;

TRUNCATE TABLE orders;

LOAD DATA LOCAL INFILE 'C:/Users/mubar/Downloads/archive (2)/olist_orders_dataset.csv'
INTO TABLE orders CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"'
LINES TERMINATED BY '\n' IGNORE 1 LINES
(order_id, customer_id, order_status, @d1, @d2, @d3, @d4, @last)
SET order_purchase_timestamp = NULLIF(@d1,''),
    order_approved_at = NULLIF(@d2,''),
    order_delivered_carrier_date = NULLIF(@d3,''),
    order_delivered_customer_date = NULLIF(@d4,''),
    order_estimated_delivery_date = NULLIF(TRIM(TRAILING '\r' FROM @last),'');

SHOW WARNINGS;
SELECT COUNT(*) FROM orders;