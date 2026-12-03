-- WHERE clause
SELECT prod_name, prod_price
FROM products
WHERE prod_price = 3.49;

SELECT prod_name, prod_price
FROM products
WHERE prod_price < 10;

SELECT prod_name, prod_price
FROM products
WHERE prod_price <= 10;

SELECT vendors_id, prod_name
FROM products
WHERE vendors_id != 2;

SELECT prod_name, prod_price
FROM products
WHERE prod_price BETWEEN 5 AND 10;

SELECT prod_name
FROM products 
WHERE prod_price IS NULL;

SELECT vendors_id
FROM vendors
WHERE vendors_state IS NULL;
