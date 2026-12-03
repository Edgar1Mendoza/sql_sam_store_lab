-- Make sure to use a SELECT and a WHERE clause before you try to UPDATE or DELETE.
-- This is a good practice to make sure that you are not deleting or updating all of the rows in a table.

-- UPDATE
UPDATE products
SET product_price = 9.99
WHERE product_id = 1;

UPDATE products
SET prod_price = ROUND(prod_price * 1.10, 2)
WHERE vendors_id = 2;

UPDATE customers
SET customer_email = 'tony.stark@starkindustries.com',
    customer_contact = 'Anthony Stark'
WHERE customer_name = 'Stark Industries';

UPDATE products --products p
SET prod_desc = COALESCE(p.prod_desc, '') || ' (USA Supplier)'
FROM vendors v
WHERE p.vendors_id = v.vendors_id
  AND v.vendors_country = 'USA';

-- DELETE
DELETE FROM products
WHERE product_id = 1;

DELETE FROM customers
WHERE customer_name = 'Oscorp Industries';

-- TRUNCATE
-- Empty a table and reset the IDENTITY counter
-- TRUNCATE TABLE order_items RESTART IDENTITY CASCADE;

UPDATE products
SET prod_price = prod_price * 0.90
WHERE prod_price > 50.00
-- RETURNING prod_id, prod_name, prod_price AS new_discounted_price;

DELETE FROM customers
WHERE customer_email IS NULL
-- RETURNING customer_id, customer_name, customer_city;
