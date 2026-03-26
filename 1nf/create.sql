-- Перша нормальна форма (1НФ)

CREATE TABLE orders_1nf (
    id INT,
    product_name VARCHAR(100),
    count INT,
    client_address VARCHAR(255),
    date DATE,
    client VARCHAR(100),
    PRIMARY KEY (id, product_name)
);
