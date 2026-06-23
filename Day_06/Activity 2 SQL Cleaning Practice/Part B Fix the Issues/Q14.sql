-- 14. Handle NULL emails: UPDATE them to 'not.provided@placeholder.com'. (4 pts)
UPDATE orders SET email = 'not.provided@placeholder.com' WHERE email IS NULL;