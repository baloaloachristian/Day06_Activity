-- 11. Standardize all status values (e.g., 'completed' → 'Completed'). (5 pts)
UPDATE orders SET status = 'Completed'
WHERE LOWER(status) = 'completed';