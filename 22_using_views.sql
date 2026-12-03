-- CREATE views

-- CREATE OR REPLACE VIEW v_customer_orders AS
SELECT 
    c.customer_id,
    c.customer_name,
    o.order_num,
    o.order_date,
    p.prod_name,
    oi.quantity,
    oi.item_price,
    ROUND(oi.quantity * oi.item_price, 2) AS expanded_price
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_num = oi.order_num
JOIN products p ON oi.prod_id = p.prod_id;

-- Retrieve customer's specific orders history
SELECT order_num, prod_name, quantity, expanded_price 
FROM v_customer_orders 
WHERE customer_name = 'Coyote Inc.';


-- CREATE OR REPLACE VIEW v_order_totals AS
SELECT 
    o.order_num,
    o.order_date,
    c.customer_name,
    COALESCE(c.customer_contact, 'N/A') AS customer_contact,
    SUM(oi.quantity * oi.item_price) AS total_order_amount
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN order_items oi ON o.order_num = oi.order_num
GROUP BY o.order_num, o.order_date, c.customer_name, c.customer_contact;
-- Filter orders in which the total amount is greater than $50
SELECT order_num, customer_name, total_order_amount
FROM v_order_totals
WHERE total_order_amount > 50.00
ORDER BY total_order_amount DESC;


-- CREATE OR REPLACE VIEW v_clean_customer_directory AS
SELECT 
    customer_id,
    customer_name,
    COALESCE(customer_contact, 'N/A') AS contact_person,
    customer_city || ', ' || customer_country AS full_location,
    COALESCE(customer_email, 'No email registered') AS email_status
FROM customers;
-- Delete the view
DROP VIEW IF EXISTS v_customer_orders;
