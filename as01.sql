DROP DATABASE if exists as01;
CREATE DATABASE as01;
USE as01;

CREATE TABLE customers (
	customer_id INT PRIMARY KEY, 
    customer_name VARCHAR(30)
    );

INSERT INTO customers VALUES
	(1, 'Alex'),
    (2, 'Olha'),
    (3, 'Petro'), 
    (4, 'Bob'), 
    (5, 'Artem');
    
CREATE TABLE goods ( 
	good_id INT PRIMARY KEY,
    good_name VARCHAR(30),
    good_type VARCHAR(30), 
    good_price DECIMAL(5, 2)
    ); 
    
INSERT INTO goods VALUES
	(1, 'T-shirt', 'Clothing', 20.00), 
    (2, 'Boots', 'Shoes', 30.45), 
    (3, 'Sandals', 'Shoes', 15.70),
    (4, 'Jeans', 'Clothing', 17.85),
    (5, 'Belt', 'Accessories', 12.35);

CREATE TABLE orders ( 
	order_id INT PRIMARY KEY, 
    customer_id INT, 
    good_id INT, 
    date_order DATE
    ); 
    
INSERT INTO orders VALUES
	(1, 1, 3, '2025-09-11'), 
    (2, 2, 1, '2025-10-12'), 
    (3, 3, 2, '2025-08-30'), 
    (4, 4, 5, '2025-09-10'), 
    (5, 4, 2, '2025-09-05'),
    (6, 5, 1, '2025-10-10'),
    (7, 3, 4, '2025-09-09'),
    (8, 2, 5, '2025-09-16');
    
CREATE TABLE discount ( 
	discount_id INT PRIMARY KEY, 
    good_type VARCHAR(30), 
    discount_amount INT
    );
    
INSERT INTO discount VALUES 
	(1, 'Clothing', 10), 
    (2, 'Shoes', 12), 
    (3, 'Clothing', 9), 
    (4, 'Shoes', 7), 
    (5, 'Accessories', 5);

CREATE TABLE suppliers ( 
	supplier_id INT PRIMARY KEY, 
    supplier_name VARCHAR(30), 
    good_type VARCHAR(30)
    ); 

INSERT INTO suppliers VALUES
	(1, 'Nike', 'Shoes'), 
    (2, 'Stone Island', 'Clothing'), 
    (3, 'Givenchy', 'Accessories'); 
    
DELETE FROM discount
WHERE discount_id IN (3, 2);

SELECT 
	c.customer_id,
    c.customer_name,
    g.good_name, 
    g.good_price,
    o.order_id, 
	d.discount_amount, 
	s.supplier_name,
    o.date_order
FROM orders o 
JOIN customers c ON o.customer_id = c.customer_id
JOIN goods g ON o.good_id = g.good_id
JOIN discount d ON g.good_type = d.good_type
JOIN suppliers s ON g.good_type = s.good_type;



WITH top_orders AS (
	SELECT 
		c.customer_id, 
		c.customer_name, 
		g.good_name, 
		g.good_price - d.discount_amount AS price_after,
		s.supplier_name,
		o.date_order
    FROM orders o 
    JOIN customers c ON o.customer_id = c.customer_id 
	JOIN goods g ON o.good_id = g.good_id
    JOIN discount d ON g.good_type = d.good_type
    JOIN suppliers s ON g.good_type = s.good_type
	)
    SELECT * 
    FROM top_orders
    WHERE price_after >= 10
	ORDER BY price_after DESC
    LIMIT 3;

SELECT 
	g.good_type,
	COUNT(*) AS total_orders
FROM orders o
JOIN goods g ON o.good_id = g.good_id
GROUP BY g.good_type
HAVING COUNT(*) >=  2;

SELECT
	customer_name
FROM customers 
WHERE customer_id IN ( 
	SELECT 
		customer_id 
    FROM orders 
    WHERE good_id = 2 OR good_id = 3
    );

SELECT 
c.customer_name,
g.good_name
FROM orders o 
JOIN customers c ON o.customer_id = c.customer_id 
JOIN goods g ON o.good_id = g.good_id
WHERE good_type = 'Shoes'

UNION ALL

SELECT 
c.customer_name,
g.good_name
FROM orders o 
JOIN customers c ON o.customer_id = c.customer_id 
JOIN goods g ON o.good_id = g.good_id
WHERE good_type = 'Accessories';



