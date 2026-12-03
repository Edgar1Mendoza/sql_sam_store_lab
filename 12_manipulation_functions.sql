-- EXTRACT() function
SELECT
    order_num,
    order_date,
    EXTRACT(YEAR FROM order_date) AS order_year,
    EXTRACT(MONTH FROM order_date) AS order_month,
    EXTRACT(DAY FROM order_date) AS order_day
FROM orders;

SELECT order_num, order_date
FROM orders
WHERE EXTRACT(YEAR FROM order_date) = 2026;

SELECT order_num, TO_CHAR(order_date, 'DD/MM/YYYY HH12:MI AM') AS formatted_date
FROM orders;


-- TO_CHAR() function
SELECT
    order_num,
    order_date,
    TO_CHAR(order_date, 'DD/MM/YYYY HH12:MI AM') AS formatted_date
FROM orders;


-- ROUND(), ABS(), CEIL(), and FLOOR() functions
SELECT
    prod_id,
    prod_price,
    ROUND(prod_price, 2) AS prod_price_rounded
FROM products;

SELECT
    prod_id,
    prod_price,
    (prod_price/3) AS prod_price_divided,
    ROUND((prod_price/3), 4) AS prod_price_rounded
FROM products;

SELECT
    prod_id,
    prod_price,
    ABS(prod_price) AS prod_price_abs,      -- absolute value
    CEIL(prod_price) AS prod_price_ceil,    -- round up
    FLOOR(prod_price) AS prod_price_floor   -- round down
FROM products;


-- SQRT() function
SELECT
    prod_id,
    prod_price,
    SQRT(prod_price) AS prod_price_sqrt
FROM products;


-- UPPER() and LOWER() functions
SELECT vendors_name, UPPER(vendors_name) AS vend_name_upcase
FROM vendors
ORDER BY vendors_name;

SELECT
    prod_name,
    UPPER(prod_name) AS prod_name_upper,
    LOWER(prod_name) AS prod_name_lower
FROM products;


-- LENGTH() function
SELECT vendors_name, LENGTH(vendors_name) AS name_length
FROM vendors
ORDER BY name_length DESC;


-- TRIM(), LTRIM(), and RTRIM() functions
SELECT
    prod_name,
    TRIM(prod_name) AS prod_name_trim,
    LTRIM(prod_name) AS prod_name_ltrim,
    RTRIM(prod_name) AS prod_name_rtrim
FROM products;


-- REPLACE() function
SELECT
    prod_name,
    REPLACE(prod_name, ' ', '->') AS prod_name_replaced
FROM products;


-- LEFT() and RIGHT() functions
SELECT
    prod_name,
    LEFT(prod_name, 3) AS prod_name_left,
    RIGHT(prod_name, 3) AS prod_name_right
FROM products;

SELECT cust_contact, LEFT(cust_contact, 3) AS initials
FROM Customers
WHERE cust_contact IS NOT NULL;


-- SUBSTRING() function
SELECT
    prod_name,
    SUBSTRING(prod_name, 1, 3) AS prod_name_substr
FROM products;
