-- Individual columns
SELECT prod_name
FROM products;

SELECT prod_price
FROM products;

SELECT registration_date
FROM products;


-- Multiple columns
SELECT prod_id,prod_name, prod_price
FROM products;

SELECT customer_id, customer_name, customer_email
FROM customers;

SELECT order_num, order_date
FROM orders;


-- All columns
SELECT *
FROM products;

SELECT *
FROM customers;

SELECT *
FROM orders;
