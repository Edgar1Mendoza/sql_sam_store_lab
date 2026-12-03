CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    customer_address VARCHAR(255),
    customer_city VARCHAR(50),
    customer_state VARCHAR(50),
    customer_zip VARCHAR(20),
    customer_country VARCHAR(50),
    customer_contact VARCHAR(50),
    customer_email VARCHAR(50),
    registration_date DATE DEFAULT CURRENT_DATE
);

-- \dt

INSERT INTO customers (
    customer_name, 
    customer_address, 
    customer_city, 
    customer_state, 
    customer_zip, 
    customer_country, 
    customer_contact, 
    customer_email
) VALUES
('Coyote Inc.', '200 Maple Lane', 'Detroit', 'MI', '44444', 'USA', 'Yyle Coyote', 'ycoyote@coyote.com'),
('Wascally Wabbit', '109 Pine Road', 'Redwood City', 'CA', '94063', 'USA', 'Elmer Fudd', NULL),
('Yosemite Sham', '300 Market Street', 'St. Louis', 'MO', '63101', 'USA', NULL, NULL),
('Fuzzbee', '123 Main Street', 'Anytown', 'ON', 'N0B 1E0', 'Canada', 'Jack Jones', 'jjones@fuzzbee.com'),
('E. Buster', NULL, 'Coventry', 'Warwick', NULL, 'UK', NULL, NULL),
('Toys Emporium', '4545 53rd Street', 'Chicago', 'IL', '60601', 'USA', 'Jessica Rabbit', 'jrabbit@toysemp.com'),
('Duck Dodgers', '1001 Space Way', 'Arlington', 'VA', '22201', 'USA', 'Daffy Duck', 'dodgers@spacecadet.com'),
('Thundercats Lair', 'Cats Eye Mountain', 'London', 'Greater London', NULL, 'UK', 'Lion-O', NULL),
('ACME Industrial', NULL, 'Phoenix', 'AZ', NULL, 'USA', NULL, 'orders@acmeind.com'),
('Maple Leaf Toys', '500 Yonge Street', 'Toronto', 'ON', 'M4Y 1X9', 'Canada', 'Bob Maple', 'bob@mapleleaftoys.ca'),
('Road Runner Corp', 'Runners Track 1', 'Moab', 'UT', '84532', 'USA', NULL, NULL),
('Outback Outdoors', '42 Wallaby Way', 'Sydney', 'NSW', '2000', 'Australia', 'Sherman Dentist', 'p_sherman@outback.com.au'),
('Mystery Machine Inc.', NULL, 'Coolsville', 'OH', NULL, 'USA', 'Fred Jones', NULL),
('Stonehenge Artifacts', 'Salisbury Plain', 'Wiltshire', NULL, 'SP4 7DE', 'UK', 'Arthur Pendragon', 'king_arthur@camelot.co.uk'),
('Tazmanian Devil Ltd', '99 Whirlwind Dr', 'Hobart', 'TAS', '7000', 'Australia', 'Taz Devil', NULL),
('Initech LLC', '4120 Freemont Ave', 'Austin', 'TX', '78701', 'USA', 'Peter Gibbons', 'pgibbons@initech.com');;
