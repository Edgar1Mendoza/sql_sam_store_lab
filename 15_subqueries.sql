-- Subqueries in the WHERE clause
SELECT customer_id
FROM orders
WHERE order_num IN (
    SELECT order_num
    FROM order_items
    WHERE prod_id = 13
);

SELECT customer_name, customer_contact
FROM customers
WHERE customer_id IN (
    SELECT customer_id
    FROM orders
    WHERE order_num IN (
        SELECT order_num
        FROM order_items
        WHERE prod_id = 18
    )
);


-- Calculated Fields (Correlated Subqueries)
SELECT customer_id, 
       customer_name,
       (
           SELECT COUNT(*) 
           FROM orders AS o
           WHERE o.customer_id = c.customer_id
       ) AS total_orders
FROM customers AS c
ORDER BY total_orders DESC;


/*
Find prod_id for Basic tool kit in products table
Find order_num for prod_id in order_items table
Find customer_id for order_num in orders table
Finally get the customer_name and customer_contact who bought Basic tool kit.
*/
SELECT
    customer_name,
    COALESCE(customer_contact, 'N/A') AS customer_contact
FROM customers
WHERE customer_id IN (
    SELECT customer_id
    FROM orders
    WHERE order_num IN (
        SELECT order_num
        FROM order_items
        WHERE prod_id = (
            SELECT prod_id 
            FROM products 
            WHERE prod_name = 'Basic tool kit'
        )
    )
);