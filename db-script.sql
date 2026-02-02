CREATE DATABASE ecommerce;
USE ecommerce;
CREATE TABLE inventory (
    product_id INT PRIMARY KEY,
    quantity INT NOT NULL
);
CREATE TABLE orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    product_id INT,
    quantity INT,
    order_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (product_id) REFERENCES inventory(product_id)
);
-- Insert sample data
INSERT INTO inventory (product_id, quantity) VALUES (1, 1000000);

UPDATE inventory SET quantity = 1000000 WHERE product_id = 1;