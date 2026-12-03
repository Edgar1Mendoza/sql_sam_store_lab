CREATE TABLE order_items (
    order_num INTEGER NOT NULL,
    order_item INTEGER NOT NULL,
    prod_id INTEGER NOT NULL,
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    item_price NUMERIC(10, 2) NOT NULL,
    
    PRIMARY KEY (order_num, order_item),

    CONSTRAINT fk_order
        FOREIGN KEY (order_num) 
        REFERENCES orders (order_num) 
        ON DELETE CASCADE,

    CONSTRAINT fk_product
        FOREIGN KEY (prod_id) 
        REFERENCES products (prod_id) 
        ON DELETE CASCADE
);

-- \dt

INSERT INTO order_items (order_num, order_item, prod_id, quantity, item_price) VALUES 
(1, 1, 1, 1, 5.99),
(1, 2, 4, 2, 10.00),
(2, 1, 21, 1, 18.50),
(3, 1, 6, 1, 12.99),
(3, 2, 9, 5, 28.00),
(4, 1, 13, 1, 29.99),
(5, 1, 10, 3, 3.49),
(5, 2, 11, 2, 3.49),
(6, 1, 3, 1, 14.99),
(6, 2, 14, 4, 4.50),
(7, 1, 5, 1, 45.50),
(8, 1, 8, 1, 25.00),
(9, 1, 12, 10, 4.12),
(10, 1, 18, 2, 15.99),
(10, 2, 19, 1, 9.50),
(11, 1, 20, 1, 24.99),
(12, 1, 13, 1, 29.99),
(13, 1, 24, 1, 65.00),
(14, 1, 18, 3, 15.00),
(15, 1, 2, 1, 9.99),
(16, 1, 23, 1, 39.99);
