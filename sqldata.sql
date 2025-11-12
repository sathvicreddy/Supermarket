CREATE TABLE users (
    id INT NOT NULL AUTO_INCREMENT, 
    username VARCHAR(50), 
    password VARCHAR(100), 
    role ENUM('admin','cashier'), 
    PRIMARY KEY (id), 
    UNIQUE KEY (username));

CREATE TABLE sales (
    id INT NOT NULL AUTO_INCREMENT, 
    datetime DATETIME DEFAULT CURRENT_TIMESTAMP, 
    total_amount DECIMAL(10,2), cashier_id INT, 
    PRIMARY KEY (id), 
    FOREIGN KEY (cashier_id) REFERENCES users(id));


CREATE TABLE sale_items (
    id INT NOT NULL AUTO_INCREMENT, 
    sale_id INT, product_id INT, 
    quantity INT, 
    price DECIMAL(10,2), 
    PRIMARY KEY (id), 
    FOREIGN KEY (sale_id) REFERENCES sales(id), 
    FOREIGN KEY (product_id) REFERENCES products(id));

CREATE TABLE products (
    id INT NOT NULL AUTO_INCREMENT, 
    name VARCHAR(100), 
    price DECIMAL(10,2), 
    quantity INT, 
    category VARCHAR(50), 
    PRIMARY KEY (id));

CREATE TABLE logs (
    id INT NOT NULL AUTO_INCREMENT, 
    username VARCHAR(50), 
    role VARCHAR(20), 
    message TEXT, 
    timestamp DATETIME DEFAULT CURRENT_TIMESTAMP, 
    PRIMARY KEY (id));