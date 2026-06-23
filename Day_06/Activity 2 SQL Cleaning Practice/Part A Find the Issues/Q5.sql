-- 5. Use SELECT DISTINCT category to find all unique category values. Which ones are inconsistent? (3
-- pts)
SELECT * 
FROM orders 
WHERE category IN (SELECT DISTINCT category FROM orders) ORDER BY category;

--RESULTS 30 ROWS