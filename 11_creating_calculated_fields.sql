-- Concatenating Fields
SELECT
    CONCAT_WS(' - ', vendors_id, vendors_name) AS address
FROM vendors;

SELECT
    customer_name,
    CONCAT_WS(', ', customer_address, customer_city, customer_state, customer_zip) AS address
FROM customers;


-- Creating a Calculated Field
SELECT 
    CONCAT_WS(',',order_num, order_item) AS order_item_number,
    quantity,
    item_price,
    quantity * item_price AS total_price
FROM order_items
ORDER BY order_num, order_item;

-- This query is calculating a (due date) that is exactly 7 days after the date each order was placed (order_date).
/*  SELECT
        order_num,
        order_date,
        order_date + INTERVAL '7 days' AS due_date -- This is POSTGRESQL
    FROM orders; */