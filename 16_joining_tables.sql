-- INNER JOIN
SELECT *
FROM customers AS c
INNER JOIN orders AS o
    ON c.customer_id = o.customer_id;

SELECT 
    p.prod_name, 
    p.prod_price, 
    v.vendors_name
FROM products AS p
INNER JOIN vendors AS v
    ON p.vendors_id = v.vendors_id;

-- Same example as the previous chapter (Subqueries in the WHERE clause)
SELECT 
    c.customer_name,
    COALESCE(c.customer_contact, 'N/A') AS customer_contact,
    o.order_date,
    p.prod_name
FROM customers c
INNER JOIN orders o 
    ON c.customer_id = o.customer_id
INNER JOIN order_items oi 
    ON o.order_num = oi.order_num
INNER JOIN products p 
    ON oi.prod_id = p.prod_id
WHERE p.prod_name = 'Basic tool kit';
