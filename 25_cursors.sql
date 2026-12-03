-- DO $$
-- DECLARE
--     cur_customers CURSOR FOR 
--         SELECT customer_name, COALESCE(customer_email, 'sin_email@tienda.com') AS email 
--         FROM customers;

--     v_rec RECORD;
-- BEGIN
--     OPEN cur_customers;

--     LOOP
--         FETCH cur_customers INTO v_rec;
--         EXIT WHEN NOT FOUND;

--         RAISE NOTICE 'Cliente procesado: % | Contacto: %', v_rec.customer_name, v_rec.email;
--     END LOOP;

--     CLOSE cur_customers;
-- END;
-- $$;


ALTER TABLE products 
ADD CONSTRAINT chk_positive_price CHECK (prod_price > 0);

ALTER TABLE order_items 
ADD CONSTRAINT chk_min_quantity CHECK (quantity > 0);


ALTER TABLE customers 
ADD CONSTRAINT unq_customer_email UNIQUE (customer_email);


-- Indexes
CREATE INDEX idx_orders_customer_id ON orders(customer_id);

CREATE INDEX idx_order_items_prod_id ON order_items(prod_id);


-- Multiple Indexes
CREATE INDEX idx_customers_location ON customers(customer_city, customer_country);


-- Partial Index (PostgreSQL exclusive)
CREATE INDEX idx_expensive_products ON products(prod_price) 
WHERE prod_price >= 20.00;
