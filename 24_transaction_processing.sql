BEGIN;

    -- 1. Insert the order header
    INSERT INTO orders
        (order_date, customer_id)
    VALUES
        (CURRENT_TIMESTAMP, 1000000001)
    --RETURNING order_num;

    -- Let's assume that the order generated was order_num = 20010

    -- 2. Insert the order items
    INSERT INTO order_items
        (order_num, order_item, prod_id, quantity, item_price)
    VALUES
        (20010, 1, 'ANV01', 2, 9.99),
        (20010, 2, 'TNT01', 1, 19.99);

    -- 3. If both operations were successful, commit the changes
    COMMIT;
END;


BEGIN;

    -- Insert a order sample
    INSERT INTO orders
        (order_date, customer_id)
    VALUES
        (CURRENT_TIMESTAMP, 1000000002);

    -- Update the price of the product by mistake
    UPDATE products
SET prod_price = 0.01
WHERE prod_id = 'TNT01';

    -- Oops! We found the error before saving. Reverting everything:
    ROLLBACK;
END;


BEGIN;

    -- Step 1: Insert a new vendor
    INSERT INTO vendors
        (vendors_name, vendors_city, vendors_country)
    VALUES
        ('ACME Labs', 'Albuquerque', 'USA');

    -- Create the savepoint/checkpoint
    --SAVEPOINT vendor_created;

    -- Step 2: Insert a new product associated with the vendor
    INSERT INTO products
        (prod_id, prod_name, prod_price, vendors_id)
    VALUES
        ('TEST1', 'Test Product', 15.00, 99999);
    -- vender ID doesn't exist

    -- If the second step fails or you decide not to include it, you can roll back to the checkpoint:
    ROLLBACK
    --TO SAVEPOINT vendor_created;

    -- Confirm the transaction (will save the vendor, but will discard the product)
    COMMIT;
END;
