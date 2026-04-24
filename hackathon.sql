CREATE DATABASE hackathon1;
USE hackathon1;

CREATE TABLE Category (
    category_id VARCHAR(10) PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL,
    description TEXT
);

-- 2. Tạo bảng Sản phẩm
CREATE TABLE Product (
    product_id VARCHAR(10) PRIMARY KEY,
    product_name VARCHAR(150) NOT NULL,
    price DECIMAL(10, 2),
    status VARCHAR(20),
    category_id CHAR(3),
    FOREIGN KEY (category_id) REFERENCES Category(category_id)
);

-- 3. Tạo bảng Đơn hàng
CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    order_date DATETIME,
    total_amount DECIMAL(15, 2),
    customer_name VARCHAR(100)
);

-- 4. Tạo bảng Chi tiết đơn hàng
CREATE TABLE Order_detail (
    detail_id INT PRIMARY KEY,
    order_id INT,
    product_id VARCHAR(10),
    quantity INT,
    subtotal DECIMAL(15, 2),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Product(product_id)
);

INSERT INTO Category VALUES 
('C01', 'Coffee', 'All types of coffee beans and brews'),
('C02', 'Tea & Fruit', 'Fresh fruit juices and tea'),
('C03', 'Bakery', 'Cakes and pastries');


INSERT INTO Product VALUES 
('P001', 'Espresso', 35000.00, 'Available', 'C01'),
('P002', 'Matcha Latte', 45000.00, 'Available', 'C02'),
('P003', 'Tiramisu', 55000.00, 'Available', 'C03'),
('P004', 'Cold Brew', 50000.00, 'Out of Stock', 'C01'),
('P005', 'Croissant', 30000.00, 'Available', 'C03');


INSERT INTO Orders VALUES 
(1, '2025-01-01 08:30:00', 80000.00, 'Mr. An'),
(2, '2025-01-01 09:15:00', 45000.00, 'Ms. Hoa'),
(3, '2025-01-02 14:00:00', 140000.00, 'Mr. Binh'),
(4, '2025-01-03 10:00:00', 35000.00, 'Anonymous'),
(5, '2025-01-03 11:20:00', 90000.00, 'Ms. Lan');


INSERT INTO Order_detail VALUES 
(1, 1, 'P001', 1, 35000.00),
(2, 1, 'P004', 1, 50000.00),
(3, 3, 'P002', 3, 135000.00),
(4, 3, 'P001', 2, 70000.00),
(5, 5, 'P003', 2, 110000.00);

-- Phần 1:
-- Câu 1:
UPDATE Product SET status = 'Available' WHERE product_name = 'Cold Brew';

-- Câu 2:
UPDATE Product SET price = price * 1.1 WHERE category_id = 'C03';

-- Câu 3:
DELETE FROM Order_detail WHERE quantity = 0 OR subtotal < 50000;

-- Phần 2:
-- Câu 1:
SELECT product_id, product_name, price FROM Product 
WHERE price >= 40000 AND status = 'Available';

-- Câu 2:
SELECT order_id, order_date, customer_name FROM Orders 
WHERE customer_name LIKE 'M%';

-- Câu 3:
SELECT product_name, price FROM Product ORDER BY price DESC;

-- Câu 4:
SELECT * FROM Orders ORDER BY order_date DESC LIMIT 3;

-- Câu 5:
SELECT * FROM Product LIMIT 3 OFFSET 2;

-- Phần 3:
-- Câu 1:
SELECT p.product_name, p.price, c.category_name 
FROM Product p
JOIN Category c ON p.category_id = c.category_id;

