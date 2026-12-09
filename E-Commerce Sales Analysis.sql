create database e_commerce;
use e_commerce;
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_name VARCHAR(50) NOT NULL,
    product_name VARCHAR(50) NOT NULL,
    category VARCHAR(30),
    quantity INT CHECK (quantity > 0),
    price DECIMAL(10,2) CHECK (price > 0),
    order_date DATE
);
INSERT INTO orders
(order_id, customer_name, product_name, category, quantity, price, order_date)
VALUES
(1, 'Sanjay', 'Laptop', 'Electronics', 2, 55000, '2025-01-15'),
(2, 'sugu', 'Mobile', 'Electronics', 3, 20000, '2025-01-20'),
(3, 'varadha', 'Keyboard', 'Accessories', 5, 1500, '2025-02-10'),
(4, 'Kumar', 'Monitor', 'Electronics', 2, 12000, '2025-02-18'),
(5, 'pavi', 'Headphones', 'Accessories', 4, 2500, '2025-03-05'),
(6, 'Raji', 'Table', 'Furniture', 2, 15000, '2025-03-15'),
(7, 'Mona', 'Chair', 'Furniture', 4, 5000, '2025-04-12'),
(8, 'deva', 'Tablet', 'Electronics', 2, 30000, '2025-04-25'),
(9, 'vanitha', 'Mouse', 'Accessories', 10, 800, '2025-05-08'),
(10, 'raasiga', 'Laptop', 'Electronics', 1, 65000, '2025-05-20');
 
select lower(customer_name) as lower_case from orders;
select product_name, LEFT(product_name, 3) AS first_three_characters from orders;
select order_id, product_name, quantity, price,(quantity * price) AS total_amount FROM orders;
select product_name,(quantity * price) as total_sales from orders;
select category,sum(quantity * price) as total_sales from orders group by category having sum(quantity*price) > 50000 ;
select month(order_date) as order_month,count(*) as total_orders from orders group by month(order_date) order by order_month;
select product_name,price from orders order by price desc limit 1;
