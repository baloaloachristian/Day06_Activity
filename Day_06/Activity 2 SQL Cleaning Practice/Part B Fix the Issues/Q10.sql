-- 10. Standardize all category values (e.g., 'accessories' → 'Accessories'). (5 pts)
UPDATE orders SET category = 'Accessories'
WHERE LOWER(category) = 'accessories';