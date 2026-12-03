-- GROUP BY function
SELECT vend_id, COUNT(*) AS num_prods
FROM Products
GROUP BY vend_id;

SELECT cust_id, COUNT(*) AS orders_made
FROM Orders
GROUP BY cust_id;


-- GROUP BY (WHERE)
SELECT vend_id, COUNT(*) AS num_prods
FROM Products
WHERE prod_price >= 10.00
GROUP BY vend_id;


-- GROUP BY (HAVING)
SELECT cust_id, COUNT(*) AS orders_made
FROM Orders
GROUP BY cust_id
HAVING COUNT(*) >= 2; -- customers with at least 2 orders


-- GROUP BY (WHERE & HAVING)
SELECT vend_id, COUNT(*) AS num_prods
FROM Products
WHERE prod_price >= 10.00
GROUP BY vend_id
HAVING COUNT(*) >= 2;


-- GROUP BY (ORDER BY)
SELECT order_num, SUM(quantity * item_price) AS order_total
FROM OrderItems
GROUP BY order_num
HAVING SUM(quantity * item_price) >= 50
ORDER BY order_total DESC;
