CREATE TABLE vendors (
    vendors_id SERIAL PRIMARY KEY,
    vendors_name VARCHAR(100) NOT NULL,
    vendors_address VARCHAR(255),
    vendors_city VARCHAR(50),
    vendors_state VARCHAR(50),
    vendors_zip VARCHAR(20),
    vendors_country VARCHAR(50),
    registration_date DATE DEFAULT CURRENT_DATE
);

-- \dt

INSERT INTO vendors (
    vendors_name, 
    vendors_address, 
    vendors_city, 
    vendors_state, 
    vendors_zip, 
    vendors_country
) VALUES
('Anvil Enterprises', '123 Industrial Way', 'Detroit', 'MI', '48201', 'USA'),
('ACME Corp', '555 Coyote Canyon Rd', 'Los Angeles', 'CA', '90012', 'USA'),
('LT Supplies', '100 Parliament Street', 'London', NULL, 'SW1A 2BQ', 'UK'),
('Furball Inc.', NULL, 'Phoenix', 'AZ', NULL, 'USA'),
('Jet Enterprises', NULL, 'Paris', NULL, NULL, 'France'),
('Outpost All', '999 Mountain Road', 'Cleveland', 'OH', '44114', 'USA');
