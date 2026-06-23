-- 8. Find the test/junk data row. What is its order_id? (3 pts)
SELECT order_id
FROM orders 
WHERE customer_name = 'test' OR customer_name = 'junk';

--RESULTS 0 ROWS