-- Using the AND operator
SELECT prod_name, prod_price
FROM products
WHERE prod_price = 3.49 AND prod_id = 4;

SELECT prod_id, prod_price, prod_name
FROM products
WHERE prod_price = 3.49 AND prod_id = 4 AND prod_name = '0.5-ton anvil';


-- Using the OR operator
SELECT prod_id, prod_price, prod_name
FROM products
WHERE vendors_id = 1 OR vendors_id = 4;

SELECT prod_id, prod_price, prod_name
FROM products
WHERE vendors_id = 1 OR vendors_id = 4 OR prod_name = '0.5-ton anvil';


-- Order of Evaluation
SELECT prod_id, prod_price, prod_name
FROM products
WHERE vendors_id = 1 OR vendors_id = 4 AND prod_price = 3.49;

SELECT prod_id, prod_price, prod_name
FROM products
WHERE (vendors_id = 1 OR vendors_id = 4) AND prod_price = 3.49;


-- Using the IN operator
SELECT prod_id, prod_price, prod_name
FROM products
WHERE vendors_id IN (1, 4)
ORDER BY prod_name;

SELECT prod_id, prod_price, prod_name
FROM products
WHERE prod_id IN (1, 4, 5, 8, 11)
ORDER BY prod_name;


-- Using the NOT operator
SELECT prod_id, prod_price, prod_name
FROM products
WHERE NOT vendors_id = 1
ORDER BY prod_name;

SELECT prod_name
FROM products
WHERE vendors_id != 1
ORDER BY prod_name;
