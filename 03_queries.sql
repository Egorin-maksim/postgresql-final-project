
SELECT id,name,price FROM products
WHERE price BETWEEN 10000 AND 350000 ORDER BY price DESC,id LIMIT 5;

SELECT DISTINCT name FROM products
WHERE name ILIKE '%ноутбук%' AND category_id IN (1,2) ORDER BY name;

SELECT id,name,description,CASE WHEN description IS NULL THEN 'Описание отсутствует'
 ELSE 'Описание заполнено' END AS description_status
FROM products WHERE description IS NULL ORDER BY id;

SELECT o.id AS order_id,c.name AS customer_name,p.name AS product_name,
 oi.quantity,oi.price,oi.quantity*oi.price AS line_total
FROM orders o INNER JOIN customers c ON c.id=o.customer_id
INNER JOIN order_items oi ON oi.order_id=o.id
INNER JOIN products p ON p.id=oi.product_id ORDER BY o.id,p.id;

SELECT c.id,c.name,c.email FROM customers c
LEFT JOIN orders o ON o.customer_id=c.id WHERE o.id IS NULL ORDER BY c.id;

SELECT c.id,c.name,COUNT(t.id) AS orders_count,
 COALESCE(SUM(t.order_total),0) AS total_amount,
 COALESCE(ROUND(AVG(t.order_total),2),0) AS average_order
FROM customers c LEFT JOIN (
 SELECT o.id,o.customer_id,COALESCE(SUM(oi.quantity*oi.price),0) AS order_total
 FROM orders o LEFT JOIN order_items oi ON oi.order_id=o.id
 WHERE o.status <> 'cancelled' GROUP BY o.id,o.customer_id
) t ON t.customer_id=c.id GROUP BY c.id,c.name ORDER BY total_amount DESC,c.id;

SELECT c.id,c.name,COUNT(o.id) AS orders_count FROM customers c
INNER JOIN orders o ON o.customer_id=c.id GROUP BY c.id,c.name
HAVING COUNT(o.id)>=2 ORDER BY orders_count DESC,c.id;

SELECT id,name,price FROM products WHERE price>(SELECT AVG(price) FROM products)
ORDER BY price DESC,id;


WITH category_revenue AS (
 SELECT c.id,c.name AS category_name,SUM(oi.quantity*oi.price) AS revenue
 FROM categories c JOIN products p ON p.category_id=c.id
 JOIN order_items oi ON oi.product_id=p.id JOIN orders o ON o.id=oi.order_id
 WHERE o.status IN ('paid','completed') GROUP BY c.id,c.name
)
SELECT category_name,revenue FROM category_revenue ORDER BY revenue DESC,id LIMIT 3;


SELECT c.name AS category_name,p.name AS product_name,p.price,
 ROW_NUMBER() OVER (PARTITION BY p.category_id ORDER BY p.price DESC,p.id) AS price_rank
FROM products p JOIN categories c ON c.id=p.category_id ORDER BY c.name,price_rank;
