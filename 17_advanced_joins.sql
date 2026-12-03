-- Find where the customer 'Coyote Inc.' is located
-- And also find other customers that are in the same state

-- Subquery (Slow version)
SELECT customer_name, customer_city, customer_country
FROM customers
WHERE customer_id IN (
    SELECT customer_id
    FROM customers
    WHERE customer_name = 'Coyote Inc.'
);

-- Self Join (Optimized version)
SELECT c1.customer_name, c1.customer_city, c1.customer_country
FROM customers AS c1
JOIN customers AS c2 
  ON c1.customer_city = c2.customer_city
 AND c1.customer_country = c2.customer_country
WHERE c2.customer_name = 'Coyote Inc.'
  AND c1.customer_name <> 'Coyote Inc.';

-- Find customers that have never placed an order
-- Left Outer Join
SELECT 
    c.customer_id, 
    c.customer_name, 
    o.order_num
FROM customers c
LEFT JOIN orders o 
  ON c.customer_id = o.customer_id
WHERE o.order_num IS NULL;

-- Find vendors that have no products
-- Right Outer Join
SELECT 
    v.vendors_name, 
    p.prod_name
FROM products p
RIGHT JOIN vendors v 
  ON p.vendors_id = v.vendors_id
WHERE p.prod_id IS NULL;

-- Full report of orders per customer
-- External Join + Aggregation
SELECT 
    c.customer_name,
    COALESCE(c.customer_contact, 'N/A') AS customer_contact,
    COUNT(o.order_num) AS total_orders
FROM customers c
LEFT JOIN orders o 
  ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name, c.customer_contact
ORDER BY total_orders DESC;
