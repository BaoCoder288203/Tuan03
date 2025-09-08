CREATE DATABASE IF NOT EXISTS shopping_cart;
USE shopping_cart;

CREATE TABLE IF NOT EXISTS products (
    id VARCHAR(10) PRIMARY KEY,
    model VARCHAR(100) NOT NULL,
    description TEXT,
    quantity INT NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    img_url VARCHAR(255)
);

INSERT INTO products (id, model, description, quantity, price, img_url) VALUES
('PRO01', 'Iphone 15', 'iPhone 15 với thiết kế mới', 10, 99000.00, 'images/dt1.webp'),
('PRO02', 'Iphone 15 Pro', 'iPhone 15 Pro với chip A17 Pro', 10, 48000.00, 'images/dt2.jpg'),
('PRO03', 'Iphone 15 Pro Max', 'iPhone 15 Pro Max màn hình lớn', 10, 52000.00, 'images/dt3.jpg'),
('PRO04', 'Iphone 16 Pro', 'iPhone 16 Pro thế hệ mới', 10, 83000.00, 'images/dt4.webp'),
('PRO05', 'Iphone 16 Pro Max', 'iPhone 16 Pro Max cao cấp', 10, 71000.00, 'images/dt5.webp');
