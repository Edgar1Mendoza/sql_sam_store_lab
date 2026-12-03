CREATE TABLE orders (
    order_num SERIAL PRIMARY KEY,
    order_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    customer_id INTEGER NOT NULL,

    CONSTRAINT fk_customer
        FOREIGN KEY (customer_id) 
        REFERENCES customers (customer_id) 
        ON DELETE CASCADE
);

-- \dt

INSERT INTO orders (customer_id, order_date) VALUES 
(1, '2026-01-15 09:30:00'),
(1, '2026-03-22 14:15:00'),
(2, '2026-01-15 10:45:00'),
(3, '2026-02-10 16:20:00'),
(4, '2026-02-11 11:00:00'),
(6, '2026-02-15 17:35:00'),
(7, '2026-03-01 08:00:00'),
(7, '2026-04-12 13:40:00'),
(10, '2026-03-05 12:10:00'),
(12, '2026-03-18 15:50:00'),
(12, '2026-05-20 09:15:00'),
(14, '2026-04-01 10:00:00'),
(16, '2026-04-18 11:25:00'),
(16, '2026-05-28 14:30:00'),
(1, '2026-06-02 16:00:00'),
(10, '2026-06-10 10:45:00');
