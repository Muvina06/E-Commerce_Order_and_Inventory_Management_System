SELECT stock_quantity
FROM Inventory
WHERE product_id = 1;

START TRANSACTION;

UPDATE Inventory
SET stock_quantity = stock_quantity - 2
WHERE product_id = 1;

COMMIT;

START TRANSACTION;

UPDATE Inventory
SET stock_quantity = stock_quantity - 5
WHERE product_id = 1;

ROLLBACK;

SELECT
    p.product_id,
    p.product_name,
    i.stock_quantity,
    CASE
        WHEN i.stock_quantity = 0 THEN 'Out of Stock'
        WHEN i.stock_quantity < 30 THEN 'Low Stock'
        ELSE 'Available'
    END AS stock_status
FROM Products p
JOIN Inventory i
    ON p.product_id = i.product_id
WHERE i.stock_quantity < 30
ORDER BY i.stock_quantity ASC;