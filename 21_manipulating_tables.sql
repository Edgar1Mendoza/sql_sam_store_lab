-- ALTER table
-- Add a phone number column
    -- ALTER TABLE customers 
    -- ADD COLUMN customer_phone VARCHAR(20);


-- Eliminate the previous column
    -- ALTER TABLE customers 
    -- DROP COLUMN customer_phone;


-- Extend the length of the customer name and make the email required
    -- ALTER TABLE customers 
        -- ALTER COLUMN customer_name TYPE VARCHAR(150),
        -- ALTER COLUMN customer_email SET NOT NULL;


-- Rename a column in PostgreSQL
    -- ALTER TABLE customers 
    -- RENAME COLUMN customer_contact TO main_contact;


-- Rewind to its original name to not alter the squema
    -- ALTER TABLE customers 
    -- RENAME COLUMN main_contact TO customer_contact;


-- Simple and safe way to drop a table (Avoids errors if the table does not exist)
DROP TABLE IF EXISTS test_table;
