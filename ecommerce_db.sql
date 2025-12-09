-- Membuat database
CREATE DATABASE ecommerce_db;
USE ecommerce_db;

-- Tabel PRODUCTS
CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nama_produk VARCHAR(100) NOT NULL,
    harga INT NOT NULL,
    deskripsi TEXT,
    stok INT NOT NULL
);

-- Tabel USERS
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nama VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL
);

-- Tabel ORDERS
CREATE TABLE orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    product_id INT,
    quantity INT,
    total INT,
    FOREIGN KEY (user_id) REFERENCES users(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);

SELECT * FROM products;

SELECT * FROM users;


SELECT orders.order_id, users.nama, products.nama_produk,
       orders.quantity, orders.total
FROM orders
JOIN users ON orders.user_id = users.id
JOIN products ON orders.product_id = products.id;

UPDATE products
SET harga = 300000, stok = 15
WHERE id = 1;


UPDATE users
SET email = 'alkautsar@test.com'
WHERE id = 1;


DELETE FROM orders WHERE product_id = 1;

DELETE FROM orders WHERE user_id = 1;

DELETE FROM products WHERE id = 1;

DELETE FROM users WHERE id = 1;







