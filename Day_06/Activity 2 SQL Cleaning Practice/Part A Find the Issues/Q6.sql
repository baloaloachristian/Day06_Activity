-- 6. Use SELECT DISTINCT status to find inconsistent status values. (2 pts)
SELECT * 
FROM orders 
WHERE status IN (SELECT DISTINCT status FROM orders) ORDER BY status;

--RESULTS 30 ROWS