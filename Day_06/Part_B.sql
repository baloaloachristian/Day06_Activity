-- Part B: SQL for Data Cleaning
-- Finding Issues First
-- Before fixing, find the problems:
-- DISTINCT — See unique values

-- What city values exist? (spot inconsistencies)
SELECT * 
FROM orders 
WHERE city IN (SELECT DISTINCT city FROM orders) ORDER BY city;


-- What category values exist?
SELECT * FROM orders WHERE category IN (SELECT DISTINCT category FROM orders) ORDER BY category;


-- Finding NULLs
-- Find rows with missing emails
SELECT * FROM orders 
WHERE email IS NULL;

-- Count how many NULLs
SELECT COUNT(*) 
FROM orders 
WHERE email IS NULL;
-- Important: Use IS NULL, not = NULL. SQL treats NULL specially.


-- Finding duplicates
-- Find customer names that appear more than once
SELECT customer_name, COUNT(*) as count
FROM orders
GROUP BY customer_name
HAVING count > 1;
-- (We’ll cover GROUP BY and HAVING in more detail later — for now, this is a useful pattern.)


-- Fixing Issues with UPDATE
-- UPDATE modifies existing data in place:
-- Fix inconsistent casing:
-- Standardize city names to proper case
UPDATE orders SET city = 'Cebu City' WHERE city = 'cebu city';
UPDATE orders SET city = 'Makati' WHERE city = 'MAKATI';
UPDATE orders SET city = 'Davao City' WHERE city = 'davao city';
UPDATE orders SET city = 'Quezon City' WHERE city = 'quezon city';


-- Fix inconsistent category casing:
-- Standardize categories
UPDATE orders SET category = 'Accessories'
WHERE LOWER(category) = 'accessories';

UPDATE orders SET category = 'Electronics'
WHERE LOWER(category) = 'electronics';

UPDATE orders SET category = 'Storage'
WHERE LOWER(category) = 'storage';


-- TRIM — Remove Extra Spaces
-- Remove leading/trailing spaces from names
UPDATE orders SET customer_name = TRIM(customer_name);


-- UPPER and LOWER — Standardize Case
-- Convert status to consistent format
UPDATE orders SET status = 'Completed'
WHERE LOWER(status) = 'completed';

-- Convert all emails to lowercase
UPDATE orders SET email = LOWER(email);


-- DELETE — Remove Bad Rows
-- Delete test/junk data
DELETE FROM orders WHERE customer_name = 'test entry';

-- Delete rows with zero quantity (invalid orders)
DELETE FROM orders WHERE quantity = 0;
-- WARNING: DELETE is permanent! Always check with SELECT first before running DELETE.


-- COALESCE / IFNULL — Handle NULL Values
-- Show 'No Email' instead of NULL
SELECT customer_name, COALESCE(email, 'No Email') as email
FROM orders;

-- IFNULL works the same way in SQLite
SELECT customer_name, IFNULL(email, 'No Email') as email
FROM orders;
-- COALESCE returns the first non-NULL value. It’s for display, not fixing the data itself.

-- To actually fix NULLs:
-- Replace NULL emails with a placeholder
UPDATE orders SET email = 'unknown@placeholder.com'
WHERE email IS NULL;


-- CASE — Conditional Cleaning
-- Standardize status values in one query
UPDATE orders SET status = CASE
    WHEN LOWER(status) = 'completed' THEN 'Completed'
    WHEN LOWER(status) = 'pending' THEN 'Pending'
    WHEN LOWER(status) = 'cancelled' THEN 'Cancelled'
    ELSE status
END;
-- CASE is like an IF/ELSE in Excel. Powerful for batch fixes.