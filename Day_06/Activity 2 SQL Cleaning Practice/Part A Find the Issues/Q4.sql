-- 4. Use SELECT DISTINCT city to find all unique city values. List them. Which ones are inconsistent? (3
-- pts)
SELECT * 
FROM orders 
WHERE city IN (SELECT DISTINCT city FROM orders) ORDER BY city;

--RESULTS 30 ROWS