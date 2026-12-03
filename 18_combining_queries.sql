-- Unified Directory (combining customers and vendors)
-- Union
SELECT 
    customer_name AS entity_name, 
    customer_city AS city, 
    customer_country AS country, 
    'customer' AS entity_type
FROM customers

UNION

SELECT 
    vendors_name AS entity_name, 
    vendors_city AS city, 
    vendors_country AS country, 
    'vendor' AS entity_type
FROM vendors

ORDER BY entity_name;


-- Union All
-- Find all states and this query keeps duplicates
SELECT customer_state 
FROM customers 
WHERE customer_state IS NOT NULL

UNION ALL

SELECT vendors_state 
FROM vendors 
WHERE vendors_state IS NOT NULL;


-- Complex Union with JOIN queries
-- First query: Customers from specific states
SELECT customer_id, customer_name, customer_city
FROM customers
WHERE customer_state IN ('MI', 'OH')

UNION

-- Second query: Customers with orders over $20
SELECT DISTINCT c.customer_id, c.customer_name, c.customer_city
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_num = oi.order_num
WHERE oi.item_price >= 20.00

ORDER BY customer_name;
