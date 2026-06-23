-- 13. Delete the test/junk data row. (3 pts)
UPDATE orders SET customer_name = 'test entry' 
WHERE customer_name = 'test' OR customer_name = 'junk';