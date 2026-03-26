# Нормалізація бази даних замовлень

## Файли

| Версія | Таблиця | DBML | ER | SQL |
|--------|---------|------|----|-----|
| Оригінал | [README.md](original/README.md) | [dbml.txt](original/dbml.txt) | [ER.png](original/ER.png) | [create.sql](original/create.sql) |
| 1НФ | [README.md](1nf/README.md) | [dbml.txt](1nf/dbml.txt) | [ER.png](1nf/ER.png) | [create.sql](1nf/create.sql) |
| 2НФ | [README.md](2nf/README.md) | [dbml.txt](2nf/dbml.txt) | [ER.png](2nf/ER.png) | [create.sql](2nf/create.sql) |
| 3НФ | [README.md](3nf/README.md) | [dbml.txt](3nf/dbml.txt) | [ER.png](3nf/ER.png) | [create.sql](3nf/create.sql) |

## Опис змін

### Оригінал -> 1НФ

- Стовпець **product_name_and_count** містив кілька значень в одній комірці (наприклад, «Лептоп: 3, Мишка: 2»).
- Розділено на атомарні значення: кожен товар — окремий рядок, додано окремі стовпці **product_name** та **count**.

### 1НФ -> 2НФ

- Складений ключ таблиці — (id, product_name).
- Стовпці **client_address**, **date**, **client** залежать лише від **id** (часткова залежність).
- Виділено дві таблиці: **orders** (інформація про замовлення) та **order_products** (товари в кожному замовленні).

### 2НФ -> 3НФ

- У таблиці **orders** існувала транзитивна залежність: id -> client -> client_address.
- Виділено окрему таблицю **clients** з ключем **id**, що містить ім'я клієнта та його адресу.
- У таблиці **orders** поля client та client_address замінено на зовнішній ключ **client_id**.

## Результат

При створенні таблиць з **3НФ** маємо такий [результат](DB.png).

```sql
mysql> SHOW TABLES;
+----------------+
| Tables_in_hw02 |
+----------------+
| clients        |
| order_products |
| orders         |
+----------------+
3 rows in set (0.01 sec)

mysql> DESCRIBE orders;
+-----------+------+------+-----+---------+----------------+
| Field     | Type | Null | Key | Default | Extra          |
+-----------+------+------+-----+---------+----------------+
| id        | int  | NO   | PRI | NULL    | auto_increment |
| client_id | int  | YES  | MUL | NULL    |                |
| date      | date | YES  |     | NULL    |                |
+-----------+------+------+-----+---------+----------------+
3 rows in set (0.01 sec)

mysql> DESCRIBE order_products;
+----------+--------------+------+-----+---------+-------+
| Field    | Type         | Null | Key | Default | Extra |
+----------+--------------+------+-----+---------+-------+
| order_id | int          | NO   | PRI | NULL    |       |
| name     | varchar(100) | NO   | PRI | NULL    |       |
| count    | int          | YES  |     | NULL    |       |
+----------+--------------+------+-----+---------+-------+
3 rows in set (0.01 sec)

mysql> DESCRIBE clients;
+---------+--------------+------+-----+---------+----------------+
| Field   | Type         | Null | Key | Default | Extra          |
+---------+--------------+------+-----+---------+----------------+
| id      | int          | NO   | PRI | NULL    | auto_increment |
| name    | varchar(100) | YES  |     | NULL    |                |
| address | varchar(255) | YES  |     | NULL    |                |
+---------+--------------+------+-----+---------+----------------+
3 rows in set (0.01 sec)
```