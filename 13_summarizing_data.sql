-- AVG statement
SELECT AVG(prod_price) AS avg_price
FROM products;

SELECT AVG(prod_price) AS avg_price
FROM products
WHERE vend_id = 2;

SELECT AVG(DISTINCT prod_price) AS avg_distinct_price
FROM Products;


-- COUNT statement
SELECT COUNT(*) AS total_customers
FROM customers;

SELECT COUNT(cust_email) AS customers_with_email
FROM customers;


-- SUM statement
SELECT SUM(prod_price) AS total_price
FROM products;

SELECT SUM(quantity) AS items_ordered
FROM order_items
WHERE order_num = 3;

SELECT SUM(quantity * item_price) AS total_order_value
FROM order_items
WHERE order_num = 10;


-- MAX statement
SELECT MAX(prod_price) AS max_price
FROM products;

-- MIN statement
SELECT MIN(prod_price) AS min_price
FROM products;


-- Combining multiple aggregate functions
SELECT
    COUNT(*) AS total_items,
    SUM(prod_price) AS total_price,
    MIN(prod_price) AS price_lowest,
    MAX(prod_price) AS price_highest,
    ROUND(AVG(prod_price), 2) AS price_avg
FROM Products;
