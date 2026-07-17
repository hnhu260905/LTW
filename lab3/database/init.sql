CREATE DATABASE IF NOT EXISTS lab3_db
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

USE lab3_db;

SET NAMES utf8mb4;

CREATE TABLE IF NOT EXISTS products (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(150) NOT NULL,
    price DECIMAL(15,2) NOT NULL DEFAULT 0,
    quantity INT NOT NULL DEFAULT 0
);

INSERT INTO products(name, price, quantity)
SELECT 'Bàn phím',350000,10
WHERE NOT EXISTS(
    SELECT 1 FROM products
    WHERE name='Bàn phím'
);

INSERT INTO products(name, price, quantity)
SELECT 'Chuột máy tính',180000,20
WHERE NOT EXISTS(
    SELECT 1 FROM products
    WHERE name='Chuột máy tính'
);

INSERT INTO products(name, price, quantity)
SELECT 'Tai nghe',450000,8
WHERE NOT EXISTS(
    SELECT 1 FROM products
    WHERE name='Tai nghe'
);