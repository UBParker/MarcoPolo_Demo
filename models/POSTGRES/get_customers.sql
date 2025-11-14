-- Get all customers with their favorite stocks
SELECT
    id,
    name,
    age,
    email,
    favorite_stock,
    created_at
FROM customers
ORDER BY created_at DESC;
