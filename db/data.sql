-- CommerceX template data. Fictional; for local development only. Run after schema.sql.
-- Passwords are placeholders, not real hashes.

INSERT INTO language (language_id, code, name) VALUES (1, 'en', 'English'), (2, 'th', 'ไทย');
INSERT INTO store (store_id, name) VALUES (1, 'CommerceX Demo Store');
INSERT INTO tax_class (tax_class_id, title) VALUES (1, 'VAT 7%');
INSERT INTO customer_group (customer_group_id, name, approval) VALUES (1, 'Default', FALSE), (2, 'Wholesale', TRUE);

INSERT INTO order_status (order_status_id, language_id, name) VALUES
 (1, 1, 'Pending'),  (1, 2, 'รอดำเนินการ'),
 (2, 1, 'Processing'), (2, 2, 'กำลังดำเนินการ'),
 (5, 1, 'Complete'), (5, 2, 'สำเร็จ'),
 (7, 1, 'Canceled'), (7, 2, 'ยกเลิก');

INSERT INTO subscription_status (subscription_status_id, name) VALUES (1, 'Pending'), (2, 'Active'), (3, 'Expired');

-- products: 1 = T-Shirt (with Size option), 2 = Mug, 3 = Notebook, 4 = T-Shirt Red (variant of 1)
INSERT INTO product (product_id, master_id, model, quantity, subtract, minimum, price, points, tax_class_id, shipping, status) VALUES
 (1, NULL, 'TS-001',  100, TRUE, 1, 350.0000, 10, 1, TRUE,  TRUE),
 (2, NULL, 'MG-001',   50, TRUE, 1, 120.0000,  5, 1, TRUE,  TRUE),
 (3, NULL, 'NB-001',   30, TRUE, 2,  80.0000,  0, 1, TRUE,  TRUE),
 (4, 1,    'TS-001-R', 20, TRUE, 1, 360.0000, 10, 1, TRUE,  TRUE);

INSERT INTO product_description (product_id, language_id, name, description) VALUES
 (1, 1, 'T-Shirt', 'Cotton t-shirt'),        (1, 2, 'เสื้อยืด', 'เสื้อยืดผ้าฝ้าย'),
 (2, 1, 'Mug', 'Ceramic mug 350 ml'),        (2, 2, 'แก้วมัค', 'แก้วเซรามิก 350 มล.'),
 (3, 1, 'Notebook', 'A5 lined notebook'),    (3, 2, 'สมุดโน้ต', 'สมุด A5 มีเส้น'),
 (4, 1, 'T-Shirt Red', 'Red variant of T-Shirt'), (4, 2, 'เสื้อยืดสีแดง', 'เสื้อยืดตัวเลือกสีแดง');

INSERT INTO product_to_store (product_id, store_id) VALUES (1,1),(2,1),(3,1),(4,1);

INSERT INTO product_discount (product_discount_id, product_id, customer_group_id, quantity, price, type, special, date_start, date_end) VALUES
 (1, 1, 1, 10, 300.0000, 'F', FALSE, NULL, NULL),          -- bulk price: 10+ pcs
 (2, 2, 1,  1,  99.0000, 'F', TRUE,  '2026-12-01', '2026-12-31'); -- special

INSERT INTO product_reward (product_reward_id, product_id, customer_group_id, points) VALUES (1, 1, 1, 10), (2, 2, 1, 5);

INSERT INTO option (option_id, type, name) VALUES (1, 'select', 'Size');
INSERT INTO option_value (option_value_id, option_id, name) VALUES (1, 1, 'S'), (2, 1, 'M'), (3, 1, 'L');
INSERT INTO product_option (product_option_id, product_id, option_id, required) VALUES (1, 1, 1, TRUE);
INSERT INTO product_option_value (product_option_value_id, product_option_id, product_id, option_value_id, quantity, subtract, price, price_prefix) VALUES
 (1, 1, 1, 1, 30, TRUE,  0.0000, '+'),
 (2, 1, 1, 2, 40, TRUE,  0.0000, '+'),
 (3, 1, 1, 3, 30, TRUE, 20.0000, '+');

-- customers: 1 = regular, 2 = affiliate
INSERT INTO customer (customer_id, customer_group_id, firstname, lastname, email, password, status, safe) VALUES
 (1, 1, 'Somchai', 'Jaidee',  'somchai@example.com', '$2y$10$PLACEHOLDER-NOT-A-REAL-HASH-000000000000000000000', TRUE, FALSE),
 (2, 1, 'Suda',    'Rakdee',  'suda@example.com',    '$2y$10$PLACEHOLDER-NOT-A-REAL-HASH-000000000000000000000', TRUE, FALSE);

INSERT INTO address (address_id, customer_id, address_1, city, postcode, country_id, zone_id) VALUES
 (1, 1, '123 Sukhumvit Rd', 'Bangkok',    '10110', 209, 0),
 (2, 2, '45 Nimman Rd',     'Chiang Mai', '50200', 209, 0);

INSERT INTO customer_affiliate (customer_id, tracking, commission, status) VALUES (2, 'SUDA2026', 5.00, TRUE);

INSERT INTO subscription_plan (subscription_plan_id, name, frequency, cycle, duration, trial_status) VALUES
 (1, 'Monthly mug club', 'month', 1, 12, FALSE);

INSERT INTO coupon (coupon_id, name, code, type, discount, logged, uses_total, uses_customer, status) VALUES
 (1, 'Welcome 10%', 'WELCOME10', 'P', 10.0000, FALSE, 100, 1, TRUE);

-- cart: customer 1 (logged in) and one guest (customer_id NULL)
INSERT INTO cart (cart_id, store_id, customer_id, session_id, product_id, subscription_plan_id, option, quantity) VALUES
 (1, 1, 1,    'sess-customer-0001', 1, NULL, '{"1": 2}', 2),   -- T-Shirt size M
 (2, 1, NULL, 'sess-guest-0001',    3, NULL, '{}',       2);   -- Notebook

-- order 1: customer 1 bought 1 T-Shirt (M) + 1 Mug, used coupon WELCOME10, referred by affiliate 2
INSERT INTO orders (order_id, store_id, customer_id, customer_group_id, firstname, lastname, email, payment_method, shipping_method,
                    total, order_status_id, affiliate_id, commission, transaction_id, currency_code) VALUES
 (1, 1, 1, 1, 'Somchai', 'Jaidee', 'somchai@example.com',
  '{"name": "Credit Card", "code": "card"}', '{"name": "Flat Rate", "code": "flat"}',
  459.0000, 5, 2, 22.9500, 'TXN-DEMO-0001', 'THB');

INSERT INTO order_product (order_product_id, order_id, product_id, master_id, name, model, quantity, price, tax, total, reward) VALUES
 (1, 1, 1, NULL, 'T-Shirt', 'TS-001', 1, 350.0000, 24.5000, 374.5000, 10),
 (2, 1, 2, NULL, 'Mug',     'MG-001', 1, 120.0000,  8.4000, 128.4000,  5);

INSERT INTO order_option (order_option_id, order_id, order_product_id, product_option_id, product_option_value_id, name, value, type) VALUES
 (1, 1, 1, 1, 2, 'Size', 'M', 'select');

INSERT INTO order_total (order_total_id, order_id, code, title, value, sort_order) VALUES
 (1, 1, 'sub_total', 'Sub-Total',          470.0000, 1),
 (2, 1, 'coupon',    'Coupon (WELCOME10)',  -47.0000, 2),
 (3, 1, 'tax',       'VAT 7%',               29.6100, 3),
 (4, 1, 'shipping',  'Flat Rate',             6.3900, 4),
 (5, 1, 'total',     'Total',               459.0000, 9);

INSERT INTO order_history (order_history_id, order_id, order_status_id, notify, comment) VALUES
 (1, 1, 1, FALSE, 'Order placed'),
 (2, 1, 5, TRUE,  'Delivered');

INSERT INTO coupon_history (coupon_history_id, coupon_id, order_id, customer_id, amount) VALUES (1, 1, 1, 1, -47.0000);
INSERT INTO customer_reward (customer_reward_id, customer_id, order_id, description, points) VALUES (1, 1, 1, 'Reward points for order 1', 15);
INSERT INTO customer_transaction (customer_transaction_id, customer_id, order_id, description, amount) VALUES
 (1, 1, NULL, 'Store credit top-up', 500.0000),
 (2, 1, 1,    'Used on order 1',     -100.0000);

-- order 2: subscription order by customer 2
INSERT INTO orders (order_id, store_id, customer_id, customer_group_id, firstname, lastname, email, payment_method, total, order_status_id, currency_code) VALUES
 (2, 1, 2, 1, 'Suda', 'Rakdee', 'suda@example.com', '{"name": "Credit Card", "code": "card"}', 120.0000, 2, 'THB');
INSERT INTO order_product (order_product_id, order_id, product_id, name, model, quantity, price, tax, total) VALUES
 (3, 2, 2, 'Mug', 'MG-001', 1, 120.0000, 0.0000, 120.0000);
INSERT INTO subscription (subscription_id, order_id, customer_id, subscription_plan_id, remaining, date_next, subscription_status_id) VALUES
 (1, 2, 2, 1, 11, '2027-01-22 00:00:00', 2);
INSERT INTO subscription_product (subscription_product_id, subscription_id, order_product_id, product_id) VALUES (1, 1, 3, 2);

-- Identity columns are GENERATED BY DEFAULT: move each sequence past the explicit ids above.
DO $$
DECLARE r record;
BEGIN
  FOR r IN
    SELECT t.relname AS tbl, a.attname AS col
    FROM pg_class t
    JOIN pg_attribute a ON a.attrelid = t.oid AND a.attidentity <> ''
    WHERE t.relnamespace = 'public'::regnamespace
  LOOP
    EXECUTE format('SELECT setval(pg_get_serial_sequence(%L, %L), COALESCE((SELECT MAX(%I) FROM %I), 0) + 1, false)',
                   r.tbl, r.col, r.col, r.tbl);
  END LOOP;
END $$;
