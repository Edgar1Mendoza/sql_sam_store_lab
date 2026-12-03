-- LIKE operator
-- % Wildcard
SELECT prod_id, prod_name
FROM products
WHERE prod_name LIKE '%anvil';

SELECT prod_id, prod_name
FROM products
WHERE prod_name LIKE '%plush toy%';

SELECT prod_id, prod_name
FROM products
WHERE prod_name LIKE '%l_s%';

SELECT prod_id, prod_name
FROM products
WHERE prod_name LIKE '__ant%';

SELECT prod_id, prod_name
FROM products
WHERE prod_name LIKE 'G%';

SELECT customer_id, customer_name
FROM customers
WHERE customer_name LIKE '%Dodgers';