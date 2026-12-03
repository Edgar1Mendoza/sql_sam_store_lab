-- Functions

-- CREATE OR REPLACE FUNCTION fn_get_customer_total_spent(p_customer_id INT)
-- RETURNS NUMERIC AS $$
-- DECLARE
--     v_total NUMERIC(10,2);
-- BEGIN
--     SELECT COALESCE(SUM(oi.quantity * oi.item_price), 0.00)
--     INTO v_total
--     FROM orders o
--     JOIN order_items oi ON o.order_num = oi.order_num
--     WHERE o.customer_id = p_customer_id;

--     RETURN v_total;
-- END;
-- $$ LANGUAGE plpgsql;

-- Retrieve the total spent by a specific customer
SELECT fn_get_customer_total_spent(1000000001);

-- Use the function in a general list of all customers
SELECT
    customer_id,
    customer_name,
    fn_get_customer_total_spent(customer_id) AS total_spent
FROM customers
ORDER BY total_spent DESC;

-- Procedures

-- CREATE OR REPLACE PROCEDURE sp_update_vendor_prices(
--     p_vendors_id INT,
--     p_percentage_increase NUMERIC
-- )
-- LANGUAGE plpgsql
-- AS $$
-- BEGIN
--     UPDATE products
--     SET prod_price = ROUND(prod_price * (1 + (p_percentage_increase / 100.0)), 2)
--     WHERE vendors_id = p_vendors_id;
-- END;
-- $$;

-- Increase the price of all products from the vendor with vendors_id = 1 by 5%
-- CALL sp_update_vendor_prices(1, 5.0);


-- CREATE OR REPLACE PROCEDURE sp_register_customer(
--     p_name VARCHAR,
--     p_city VARCHAR,
--     p_country VARCHAR,
--     p_contact VARCHAR,
--     p_email VARCHAR
-- )
-- LANGUAGE plpgsql
-- AS $$
-- BEGIN
--     INSERT INTO customers (
--         customer_name,
--         customer_city,
--         customer_country,
--         customer_contact,
--         customer_email
--     ) VALUES (
--         TRIM(p_name),
--         p_city,
--         COALESCE(p_country, 'USA'),
--         p_contact,
--         LOWER(TRIM(p_email))
--     );
-- END;
-- $$;

-- CALL sp_register_customer(
--     'Wayne Enterprises',
--     'Gotham',
--     'USA',
--     'Bruce Wayne',
--     'bruce@wayneent.com'
-- );
