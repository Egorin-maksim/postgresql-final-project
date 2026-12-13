-- Выполнять один раз после 01_schema.sql в пустой базе.
BEGIN;
INSERT INTO customers (name,email,phone) VALUES
('Рамиль','ramil@example.com',NULL),
('Сергей','sergey@example.com','87000000001'),
('Василий','vasiliy@example.com','87000000002'),
('Алексей','alex@example.com',NULL),
('Дмитрий','dmitry@example.com',NULL),
('Анна','anna@example.com',NULL),
('Мария','maria@example.com',NULL),
('Иван','ivan@example.com',NULL),
('Ольга','olga@example.com',NULL),
('Никита','nikita@example.com',NULL);
INSERT INTO categories (name,description) VALUES
('Ноутбуки','Портативные компьютеры'),('Смартфоны','Мобильные устройства'),
('Периферия','Аксессуары'),('Мониторы','Экраны'),('Комплектующие',NULL);
INSERT INTO products (category_id,name,price,description,in_stock) VALUES
(1,'Ноутбук Lenovo',250000,'16 ГБ ОЗУ',true),
(1,'Ноутбук ASUS',320000,'Игровой',true),
(1,'Ноутбук Acer',210000,'8 ГБ ОЗУ',true),
(1,'Ноутбук HP',280000,NULL,false),
(2,'Смартфон Samsung',180000,NULL,true),
(2,'Смартфон Xiaomi',120000,'128 ГБ',true),
(2,'Смартфон Apple',450000,'256 ГБ',true),
(2,'Смартфон Realme',90000,'128 ГБ',false),
(3,'Мышь Logitech',12000,'Беспроводная',true),
(3,'Клавиатура Redragon',25000,'Механическая',true),
(3,'Наушники HyperX',35000,NULL,true),
(3,'Веб-камера Logitech',22000,'1080p',true),
(4,'Монитор LG',95000,'24 дюйма',true),
(4,'Монитор Samsung',110000,'27 дюймов',true),
(4,'Монитор AOC',85000,'24 дюйма',false),
(4,'Монитор ASUS',150000,'144 Гц',true),
(5,'SSD Kingston',30000,'1 ТБ',true),
(5,'Оперативная память',24000,'16 ГБ',true),
(5,'Процессор AMD',125000,'6 ядер',true),
(5,'Видеокарта MSI',290000,NULL,true);
-- 20 заказов; клиенты 9 и 10 остаются без заказов.
INSERT INTO orders (customer_id,status,created_at)
SELECT 1 + ((g-1)%8),
 (ARRAY['completed','paid','pending','cancelled'])[1+((g-1)%4)],
 timestamp '2026-11-01 10:00:00' + (g-1)*interval '1 day'
FROM generate_series(1,20) AS s(g) ORDER BY g;
-- Две разные позиции на заказ, цена фиксируется на момент покупки.
INSERT INTO order_items (order_id,product_id,quantity,price)
SELECT o.id,p.id,1+((o.id+k)%3),p.price
FROM orders o CROSS JOIN generate_series(0,1) AS s(k)
JOIN products p ON p.id=1+((o.id-1+k*7)%20);
COMMIT;
