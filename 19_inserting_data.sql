-- Basic Insert Into
INSERT INTO customers (
    customer_name,
    customer_address,
    customer_city,
    customer_state,
    customer_zip,
    customer_country,
    customer_contact,
    customer_email
) VALUES (
    'Stark Industries',
    '10880 Wilshire Blvd',
    'Los Angeles',
    'CA',
    '90024',
    'USA',
    'Tony Stark',
    'tony@starkindustries.com'
);


-- Multiple rows
INSERT INTO vendors (
    vendors_name,
    vendors_address,
    vendors_city,
    vendors_state,
    vendors_zip,
    vendors_country
) VALUES 
  ('Wayne Enterprises', '1007 Mountain Drive', 'Gotham', 'NJ', '07001', 'USA'),
  ('Cyberdyne Systems', '18144 El Camino Real', 'Sunnyvale', 'CA', '94087', 'USA'),
  ('Aperture Science', 'Upper Peninsula', 'Cleveland', 'OH', '44101', 'USA');


-- Insert into from a SELECT query
-- Insertar en 'customers' a todos los proveedores que están ubicados en 'USA'
INSERT INTO customers (
    customer_name, 
    customer_city, 
    customer_country
)
SELECT 
    vendors_name, 
    vendors_city, 
    vendors_country
FROM vendors
WHERE vendors_country = 'USA';

-- The use of RETURNING
INSERT INTO customers (
    customer_name,
    customer_city,
    customer_country
) VALUES (
    'Oscorp Industries',
    'New York',
    'USA'
)
-- RETURNING customer_id, customer_name;
