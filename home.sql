-- Database creation phase
CREATE TABLE IF NOT EXISTS customers(
    id INT PRIMARY KEY,
    full_name VARCHAR(50),
    city VARCHAR(50)
);

CREATE TABLE IF NOT EXISTS products(
    id INT PRIMARY KEY,
    name VARCHAR(50),
    price NUMERIC(10, 2)
);

CREATE TABLE IF NOT EXISTS orders(
    id INT PRIMARY KEY,
    customer_id INT REFERENCES customers(id),
    order_date DATE
);

CREATE TABLE IF NOT EXISTS order_items(
    id INT PRIMARY KEY,
    order_id INT REFERENCES orders(id),
    product_id INT REFERENCES products(id),
    quantity INT
);


-- PHASE 2, Filling data
INSERT INTO customers (id, full_name, city) VALUES
(1, 'Ali Karimov', 'Toshkent'),
(2, 'Dilshod Akramov', 'Samarqand'),
(3, 'Malika Raximova', 'Toshkent'),
(4, 'Bekzod Ismoilov', 'Buxoro'),
(5, 'Nodira Yuldasheva', 'Andijon');


INSERT INTO products (id, name, price) VALUES
(1, 'Noutbuk', 8_000_000),
(2, 'Telefon', 3_500_000),
(3, 'Sichqoncha', 120_000),
(4, 'Klaviatura', 90_000),
(5, 'Monitor', 1_200_000);


INSERT INTO orders (id, customer_id, order_date) VALUES
(1, 1, CURRENT_DATE - INTERVAL '10 days'),
(2, 1, CURRENT_DATE - INTERVAL '40 days'),
(3, 2, CURRENT_DATE - INTERVAL '5 days'),
(4, 3, CURRENT_DATE - INTERVAL '20 days'),
(5, 4, CURRENT_DATE - INTERVAL '2 days');


INSERT INTO order_items (id, order_id, product_id, quantity) VALUES
(1, 1, 1, 1),
(2, 1, 3, 2),
(3, 2, 4, 1),
(4, 3, 2, 1),
(5, 3, 3, 3),
(6, 4, 5, 2),
(7, 5, 1, 1),
(8, 5, 2, 1);


-- PART 1 Select and Where

SELECT * FROM customers;

SELECT * FROM customers WHERE city='Toshkent';

SELECT * FROM products WHERE price>100_000;

SELECT * FROM products ORDER BY price DESC;

SELECT city, COUNT(city) FROM customers GROUP BY city HAVING COUNT(city)=1;

SELECT * FROM orders WHERE order_date >= CURRENT_DATE - INTERVAL '30 days';

-- PART 2  GROUP BY 

SELECT COUNT(id) FROM orders;


SELECT city, COUNT(city) FROM customers GROUP BY city;


SELECT products.name, COUNT(order_items.product_id) FROM order_items JOIN products ON products.id = order_items.product_id GROUP BY products.name;


SELECT MAX(price) FROM products;
SELECT MIN(price) FROM products;

SELECT orders.id, SUM(order_items.quantity) FROM order_items JOIN orders ON orders.id = order_items.product_id GROUP BY orders.id ORDER BY orders.id;

SELECT products.name, SUM(order_items.quantity) FROM order_items JOIN products ON products.id = order_items.product_id GROUP BY products.name HAVING SUM(order_items.quantity)>1;


-- PART 3 JOIN
-- 1-savol
SELECT orders.id, customers.full_name FROM orders JOIN customers on customers.id=orders.customer_id;

-- 2-savol
SELECT orders.id, products.name, order_items.quantity FROM order_items JOIN orders ON orders.id = order_items.order_id JOIN products ON products.id = order_items.product_id;

--3-savol
SELECT orders.id, customers.full_name, SUM(products.price * order_items.quantity) FROM order_items JOIN orders ON orders.id = order_items.order_id JOIN products ON products.id = order_items.product_id JOIN customers ON customers.id = orders.customer_id GROUP BY orders.id, customers.full_name;

-- 4-savol
SELECT products.price, order_items.quantity FROM order_items INNER JOIN products ON products.id = order_items.product_id;

-- 5-savol
SELECT customers.full_name, orders.order_date FROM order_items INNER JOIN orders ON orders.id = order_items.order_id INNER JOIN customers ON customers.id = orders.customer_id;

-- 6-savol
SELECT customers.id, customers.full_name, customers.city FROM customers JOIN orders ON customers.id = orders.customer_id GROUP BY customers.id;

-- 7-savol

SELECT order_items.id, order_items.order_id, products.name, products.price*order_items.quantity as sum_price FROM order_items JOIN products ON order_items.product_id = products.id WHERE (products.price*order_items.quantity)>1_000_000;

--- PART 4 JOIN part 2

-- 1-savol

SELECT customers.full_name, products.name, orders.order_date FROM orders JOIN customers ON customers.id = orders.customer_id JOIN order_items ON order_items.order_id = orders.id JOIN products ON products.id = order_items.product_id;

-- 2-savol

SELECT customers.full_name, SUM(products.price*order_items.quantity) as total_cost FROM order_items JOIN orders ON orders.id = order_items.order_id JOIN customers ON customers.id = orders.customer_id JOIN products ON products.id = order_items.product_id GROUP BY customers.id, customers.full_name;

-- 3-savol

SELECT customers.*, COUNT(orders.id) as order_count FROM customers JOIN orders ON orders.customer_id = customers.id GROUP BY customers.id, customers.full_name, customers.city ORDER BY order_count DESC LIMIT 1;

-- 4-savol
SELECT products.*, SUM(order_items.quantity) as quantity FROM order_items JOIN products ON products.id = order_items.product_id GROUP BY products.id, products.name, products.price ORDER BY quantity DESC LIMIT 1;

-- 5-savol

SELECT customers.city, SUM(products.price*order_items.quantity) as sum_price FROM order_items JOIN products ON order_items.product_id=products.id JOIN orders ON orders.id=order_items.order_id JOIN customers ON customers.id=orders.customer_id GROUP BY customers.city;

-- 6-savol

SELECT orders.id, products.nSELECT orders.id, products.* FROM order_items JOIN orders ON orders.id = order_items.order_id JOIN products ON products.id productID = order_items.product_id WHERE order_items.quantity > 1;ame, products.price FROM order_items JOIN orders ON orders.id = order_items.order_id JOIN products ON products.id = order_items.product_id WHERE order_items.quantity > 1;