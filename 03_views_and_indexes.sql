USE olist;

-- Indexes: join tez karne ke liye
CREATE INDEX ix_rev_order ON order_reviews(order_id);
CREATE INDEX ix_ord_cust ON orders(customer_id);
CREATE INDEX ix_item_prod ON order_items(product_id);
CREATE INDEX ix_item_seller ON order_items(seller_id);

-- 1. Orders (ek order = ek row)
CREATE OR REPLACE VIEW v_orders AS
SELECT o.order_id, c.customer_unique_id, c.customer_city, c.customer_state,
       o.order_status, DATE(o.order_purchase_timestamp) order_date,
       DATEDIFF(o.order_delivered_customer_date, o.order_purchase_timestamp) delivery_days,
       CASE WHEN o.order_delivered_customer_date IS NULL THEN NULL
            WHEN DATE(o.order_delivered_customer_date) > DATE(o.order_estimated_delivery_date) THEN 1
            ELSE 0 END is_late,
       r.review_score
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
LEFT JOIN (SELECT order_id, AVG(review_score) review_score
           FROM order_reviews GROUP BY order_id) r ON o.order_id = r.order_id;

-- 2. Order items
CREATE OR REPLACE VIEW v_order_items AS
SELECT order_id, order_item_id, product_id, seller_id, price, freight_value
FROM order_items;

-- 3. Products (English category)
CREATE OR REPLACE VIEW v_products AS
SELECT p.product_id,
       COALESCE(t.product_category_name_english, p.product_category_name, 'unknown') category
FROM products p
LEFT JOIN category_translation t USING (product_category_name);

-- 4. Sellers
CREATE OR REPLACE VIEW v_sellers AS
SELECT seller_id, seller_city, seller_state FROM sellers;

-- 5. Payments
CREATE OR REPLACE VIEW v_payments AS
SELECT order_id, payment_type, payment_installments, payment_value
FROM order_payments;

SELECT COUNT(*) FROM v_orders;
SELECT * FROM v_orders LIMIT 10;
SELECT * FROM v_products LIMIT 10;

USE olist;
SELECT * FROM v_orders;
SELECT * FROM v_order_items;
SELECT * FROM v_products;
SELECT * FROM v_sellers;
SELECT * FROM v_payments;