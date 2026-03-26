-- Оригінальна (ненормалізована) таблиця

CREATE TABLE orders_unnormalized (
    id INT PRIMARY KEY,
    product_name_and_count VARCHAR(255),
    client_address VARCHAR(255),
    date DATE,
    client VARCHAR(100)
);

INSERT INTO orders_unnormalized VALUES
(101, 'Лептоп: 3, Мишка: 2', 'Хрещатик 1', '2023-03-15', 'Мельник'),
(102, 'Принтер: 1', 'Басейна 2', '2023-03-16', 'Шевченко'),
(103, 'Мишка: 4', 'Комп''ютерна 3', '2023-03-17', 'Коваленко');
