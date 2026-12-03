-- Sorting Data
SELECT prod_name
FROM products
ORDER BY prod_name;


-- Sorting multiple columns
SELECT prod_id, prod_name, prod_price
FROM products
ORDER BY prod_price, prod_name;


-- Sorting by column position
SELECT prod_id, prod_price, prod_name
FROM products
ORDER BY 2,3;


-- Sorting by column DESC
SELECT prod_id, prod_price, prod_name
FROM products
ORDER BY prod_price DESC;

SELECT prod_id, prod_price, prod_name
FROM products
ORDER BY prod_price DESC, prod_name;


-- Sorting by column ASC
SELECT prod_id, prod_price, prod_name
FROM products
ORDER BY prod_price ASC;

SELECT prod_id, prod_price, prod_name
FROM products
ORDER BY prod_price ASC, prod_name;
