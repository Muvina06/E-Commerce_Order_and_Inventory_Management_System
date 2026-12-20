
CREATE DATABASE ecommerce_db;
USE ecommerce_db;
SHOW DATABASES;
SELECT DATABASE();

USE ecommerce_db;

CREATE TABLE Customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(15),
    address TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE Categories (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(100) UNIQUE NOT NULL,
    description TEXT
);


CREATE TABLE Products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(150) NOT NULL,
    category_id INT NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    description TEXT,
    FOREIGN KEY (category_id)
        REFERENCES Categories(category_id),
    CHECK (price >= 0)
);

USE ecommerce_db;

CREATE TABLE Products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(150) NOT NULL,
    category_id INT NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    description TEXT,
    FOREIGN KEY (category_id)
        REFERENCES Categories(category_id),
    CHECK (price >= 0)
);


USE ecommerce_db;

CREATE TABLE Cart (
    cart_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (customer_id)
        REFERENCES Customers(customer_id)
);


USE ecommerce_db;

CREATE TABLE Cart_Items (
    cart_item_id INT AUTO_INCREMENT PRIMARY KEY,
    cart_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL DEFAULT 1,

    FOREIGN KEY (cart_id)
        REFERENCES Cart(cart_id),

    FOREIGN KEY (product_id)
        REFERENCES Products(product_id),

    CHECK (quantity > 0),

    UNIQUE (cart_id, product_id)
);



USE ecommerce_db;

CREATE TABLE Orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total_amount DECIMAL(10,2) NOT NULL,
    order_status VARCHAR(30) DEFAULT 'Pending',

    FOREIGN KEY (customer_id)
        REFERENCES Customers(customer_id),

    CHECK (total_amount >= 0)
);


USE ecommerce_db;

CREATE TABLE Order_Items (
    order_item_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    price DECIMAL(10,2) NOT NULL,

    FOREIGN KEY (order_id)
        REFERENCES Orders(order_id),

    FOREIGN KEY (product_id)
        REFERENCES Products(product_id),

    CHECK (quantity > 0),
    CHECK (price >= 0)
);


USE ecommerce_db;

CREATE TABLE Payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    payment_method VARCHAR(50) NOT NULL,
    payment_amount DECIMAL(10,2) NOT NULL,
    payment_status VARCHAR(30) DEFAULT 'Pending',
    payment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (order_id)
        REFERENCES Orders(order_id),

    CHECK (payment_amount >= 0)
);


USE ecommerce_db;

CREATE TABLE Inventory (
    inventory_id INT AUTO_INCREMENT PRIMARY KEY,
    product_id INT NOT NULL UNIQUE,
    stock_quantity INT NOT NULL DEFAULT 0,
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,

    FOREIGN KEY (product_id)
        REFERENCES Products(product_id),

    CHECK (stock_quantity >= 0)
);



USE ecommerce_db;

CREATE TABLE Shipments (
    shipment_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL UNIQUE,
    tracking_number VARCHAR(100) UNIQUE,
    courier_name VARCHAR(100),
    shipment_status VARCHAR(50) DEFAULT 'Processing',
    shipped_date DATE,
    delivered_date DATE,

    FOREIGN KEY (order_id)
        REFERENCES Orders(order_id)
);


USE ecommerce_db;

CREATE TABLE Returns (
    return_id INT AUTO_INCREMENT PRIMARY KEY,
    order_item_id INT NOT NULL,
    return_quantity INT NOT NULL,
    return_reason VARCHAR(255),
    refund_amount DECIMAL(10,2) DEFAULT 0,
    return_status VARCHAR(30) DEFAULT 'Requested',
    return_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (order_item_id)
        REFERENCES Order_Items(order_item_id),

    CHECK (return_quantity > 0),
    CHECK (refund_amount >= 0)
);


USE ecommerce_db;

INSERT INTO Categories (category_name, description)
VALUES
('Electronics', 'Electronic gadgets and devices'),
('Fashion', 'Clothing and fashion products'),
('Home Appliances', 'Home and kitchen appliances'),
('Books', 'Educational and general books'),
('Accessories', 'Mobile and computer accessories');


INSERT INTO Customers
(customer_name, email, phone, address)
VALUES
('Arun Kumar', 'arun@gmail.com', '9876543210', 'Chennai'),
('Priya', 'priya@gmail.com', '9876543211', 'Madurai'),
('Rahul', 'rahul@gmail.com', '9876543212', 'Coimbatore'),
('Divya', 'divya@gmail.com', '9876543213', 'Trichy'),
('Karthik', 'karthik@gmail.com', '9876543214', 'Salem'),
('Sneha', 'sneha@gmail.com', '9876543215', 'Tirunelveli'),
('Vijay', 'vijay@gmail.com', '9876543216', 'Kovilpatti'),
('Anitha', 'anitha@gmail.com', '9876543217', 'Chennai'),
('Suresh', 'suresh@gmail.com', '9876543218', 'Erode'),
('Meena', 'meena@gmail.com', '9876543219', 'Thoothukudi');


USE ecommerce_db;

INSERT INTO Products
(product_name, category_id, price, description)
VALUES
('Laptop', 1, 45000, 'High performance laptop'),
('Smartphone', 1, 25000, 'Android smartphone'),
('Headphones', 1, 1500, 'Wireless headphones'),
('Smart Watch', 1, 3000, 'Fitness smart watch'),
('Bluetooth Speaker', 1, 2000, 'Portable speaker'),

('T-Shirt', 2, 599, 'Cotton casual T-shirt'),
('Jeans', 2, 1299, 'Denim jeans'),
('Shoes', 2, 1999, 'Casual footwear'),
('Saree', 2, 2499, 'Traditional saree'),
('Jacket', 2, 1799, 'Winter jacket'),

('Mixer Grinder', 3, 3500, 'Kitchen mixer grinder'),
('Electric Kettle', 3, 1200, 'Electric water kettle'),
('Microwave Oven', 3, 12000, 'Kitchen microwave oven'),
('Rice Cooker', 3, 2500, 'Automatic rice cooker'),
('Vacuum Cleaner', 3, 6500, 'Home cleaning device'),

('SQL Programming Book', 4, 650, 'Learn SQL programming'),
('Python Guide', 4, 550, 'Python learning book'),
('Database Systems', 4, 800, 'Database concepts book'),

('USB Cable', 5, 199, 'USB charging cable'),
('Wireless Mouse', 5, 499, 'Wireless computer mouse');

SELECT
    p.product_id,
    p.product_name,
    c.category_name,
    p.price
FROM Products p
JOIN Categories c
ON p.category_id = c.category_id;

INSERT INTO Inventory (product_id, stock_quantity)
VALUES
(1, 50),
(2, 75),
(3, 100),
(4, 60),
(5, 40),
(6, 120),
(7, 80),
(8, 65),
(9, 35),
(10, 45),
(11, 30),
(12, 55),
(13, 20),
(14, 40),
(15, 25),
(16, 100),
(17, 90),
(18, 70),
(19, 150),
(20, 110);

SELECT
    p.product_id,
    p.product_name,
    i.stock_quantity
FROM Products p
JOIN Inventory i
ON p.product_id = i.product_id;

INSERT INTO Cart (customer_id)
VALUES
(1),
(2),
(3),
(4),
(5);

INSERT INTO Cart_Items (cart_id, product_id, quantity)
VALUES
(1, 1, 1),
(1, 3, 2),
(1, 19, 3),
(2, 2, 1),
(2, 5, 1),
(3, 6, 2),
(3, 8, 1),
(4, 11, 1),
(4, 12, 2),
(5, 16, 1),
(5, 17, 2);

INSERT INTO Orders
(customer_id, total_amount, order_status)
VALUES
(1, 48597, 'Pending'),
(2, 27000, 'Pending'),
(3, 3197, 'Pending'),
(4, 5900, 'Pending'),
(5, 1750, 'Pending');

INSERT INTO Order_Items
(order_id, product_id, quantity, price)
VALUES
-- Arun Kumar (Order 1)
(1, 1, 1, 45000),
(1, 3, 2, 1500),
(1, 19, 3, 199),

-- Priya (Order 2)
(2, 2, 1, 25000),
(2, 5, 1, 2000),

-- Rahul (Order 3)
(3, 6, 2, 599),
(3, 8, 1, 1999),

-- Divya (Order 4)
(4, 11, 1, 3500),
(4, 12, 2, 1200),

-- Karthik (Order 5)
(5, 16, 1, 650),
(5, 17, 2, 550);


INSERT INTO Payments
(order_id, payment_method, payment_amount, payment_status)
VALUES
(1, 'UPI', 48597, 'Completed'),
(2, 'Credit Card', 27000, 'Completed'),
(3, 'Debit Card', 3197, 'Completed'),
(4, 'Cash on Delivery', 5900, 'Pending'),
(5, 'Net Banking', 1750, 'Completed');

INSERT INTO Shipments
(order_id, tracking_number, courier_name, shipment_status, shipped_date, delivered_date)
VALUES
(1, 'TRK1001', 'BlueDart', 'Delivered', '2026-12-15', '2026-12-18'),
(2, 'TRK1002', 'DTDC', 'Shipped', '2026-12-17', NULL),
(3, 'TRK1003', 'India Post', 'Processing', NULL, NULL),
(4, 'TRK1004', 'Delhivery', 'Processing', NULL, NULL),
(5, 'TRK1005', 'BlueDart', 'Delivered', '2026-12-16', '2026-12-19');

INSERT INTO Returns
(order_item_id, return_quantity, return_reason, refund_amount, return_status)
VALUES
(3, 1, 'Damaged product', 199, 'Approved'),
(5, 1, 'Product not working', 2000, 'Approved'),
(6, 1, 'Wrong size', 599, 'Requested');