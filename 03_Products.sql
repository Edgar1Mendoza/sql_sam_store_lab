CREATE TABLE products (
    prod_id SERIAL PRIMARY KEY,
    vendors_id INTEGER NOT NULL,
    prod_name VARCHAR(100) NOT NULL,
    prod_price NUMERIC(10, 2) NOT NULL,
    prod_desc TEXT,
    registration_date DATE DEFAULT CURRENT_DATE,

    CONSTRAINT fk_vendor
        FOREIGN KEY (vendors_id) 
        REFERENCES vendors (vendors_id) 
        ON DELETE CASCADE
);

-- \dt

INSERT INTO products (vendors_id, prod_name, prod_price, prod_desc) VALUES 
(1, '0.5-ton anvil', 5.99, 'Cast iron half-ton anvil, ideal for light-duty work.'),
(1, '1-ton anvil', 9.99, 'Standard heavy-duty cast iron anvil for blacksmithing.'),
(1, '2-ton anvil', 14.99, 'The ultimate anvil for heavy impact. Built to last.'),
(2, 'Bird seed', 10.00, '10 kg bag of premium bird seed to attract roadrunners quickly.'),
(2, 'Giant coyote costume', 45.50, 'Full-body plush suit. Designed for desert camouflage.'),
(2, 'Dynamite detonator', 12.99, 'Classic manual plunger control box. Cable not included.'),
(2, 'Giant safe', 89.99, 'Ultra-reinforced steel safe. Excellent for dropping from high altitudes.'),
(2, 'Giant slingshot', 25.00, 'Steel frame with high-tension rubber bands. Ground anchoring required.'),
(2, 'TNT dynamite', 30.00, 'Classic 12-pack of dynamite sticks. Store in a dry place.'),
(4, 'Fish plush toy', 3.49, 'Plush fish toy stuffed with premium catnip.'),
(4, 'Bird plush toy', 3.49, 'Interactive plush toy with realistic chirping sound.'),
(4, 'Rabbit plush toy', 4.12, 'Ultra-durable plush rabbit for active pets.'),
(3, 'Basic tool kit', 29.99, 'Contains hammer, screwdrivers, pliers, and a professional tape measure.'),
(3, 'Industrial duct tape', 4.50, 'Heavy-duty silver tape roll, waterproof and extra sticky.'),
(3, 'Super glue', 2.99, 'Instant liquid adhesive for metals, plastics, and wood.'),
(5, 'Jet propulsion helmet', 199.99, 'Helmet with integrated micro-turbines for short-distance gliding.'),
(5, 'Rocket skates', 149.99, 'Skates with solid-fuel rocket boosters. Use with extreme caution.'),
(6, 'High-power LED flashlight', 15.99, 'Rechargeable aluminum flashlight with adjustable zoom and water resistance.'),
(6, 'Tactical military compass', 9.50, 'High-precision navigation compass with glow-in-the-dark dial.'),
(6, 'Multi-purpose pocket knife', 24.99, 'Stainless steel pocket tool with 15 essential functions.'),
(1, 'Fake tunnel black paint', 18.50, 'Special high-density paint to simulate realistic tunnels on rock walls.'),
(2, 'Emergency parachute', 75.00, NULL),
(4, 'Premium cat scratching post', 39.99, 'Three-level tower with sisal scratching posts and hanging toys.'),
(6, '60L hiking backpack', 65.00, NULL);
