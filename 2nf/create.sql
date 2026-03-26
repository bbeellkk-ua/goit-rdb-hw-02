-- Друга нормальна форма (2НФ)

CREATE TABLE orders (
    id INT PRIMARY KEY,
    client_address VARCHAR(255),
    date DATE,
    client VARCHAR(100)
);

CREATE TABLE order_products (
    order_id INT,
    name VARCHAR(100),
    count INT,
    PRIMARY KEY (order_id, name),
    FOREIGN KEY (order_id) REFERENCES orders(id)
);
