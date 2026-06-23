-- 12. TRIM all customer_name values to remove leading/trailing spaces. (3 pts)
UPDATE orders SET customer_name = TRIM(customer_name);