CREATE DATABASE shop;
USE shop;

CREATE TABLE orders(
    driver_i INT AUTO_INCREMENT PRIMARY KEY,
    driver_name VARCHAR(200) NOT NULL,
    status VARCHAR(20) NOT NULL,
    trust_score INT NOT NULL,
    distance_km DECIMAL(5,2) NOT NULL
);

SELECT 
    order_id, 
    total_amount, 
    note, 
    user_id, 
    status,
    CASE 
        WHEN total_amount > 4000000 THEN 'Nguy hiểm'
        ELSE 'Bình thường'
    END AS Alert_Level
FROM orders
WHERE total_amount BETWEEN 2000000 AND 5000000
    AND status <> 'CANCELLED'
    AND (
        note LIKE '%gấp%' 
        OR user_id IS NULL
    )
ORDER BY total_amount DESC
LIMIT 20 OFFSET 40;

