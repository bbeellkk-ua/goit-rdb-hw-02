-- Третя нормальна форма (3НФ)

CREATE TABLE clients (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    address VARCHAR(255)
);

CREATE TABLE orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    client_id INT,
    date DATE,
    FOREIGN KEY (client_id) REFERENCES clients(id)
);

CREATE TABLE order_products (
    order_id INT,
    name VARCHAR(100),
    count INT,
    PRIMARY KEY (order_id, name),
    FOREIGN KEY (order_id) REFERENCES orders(id)
);
