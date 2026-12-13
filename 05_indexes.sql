
INSERT INTO products (category_id,name,price,in_stock)
SELECT 1+(g%4),'Generated Product '||g,1000+g,true
FROM generate_series(1,10000) AS s(g);
SELECT COUNT(*) AS products_count FROM products;
ANALYZE products;
ANALYZE orders;
EXPLAIN (ANALYZE, BUFFERS) SELECT id,name,price FROM products WHERE category_id=5;
EXPLAIN (ANALYZE, BUFFERS) SELECT id,name,price FROM products WHERE category_id=5;
EXPLAIN (ANALYZE, BUFFERS) SELECT id,name,price FROM products WHERE category_id=5;

CREATE INDEX idx_products_category_id ON products USING btree(category_id);
CREATE INDEX idx_orders_customer_id ON orders USING btree(customer_id);
ANALYZE products;
ANALYZE orders;
EXPLAIN (ANALYZE, BUFFERS) SELECT id,name,price FROM products WHERE category_id=5;
EXPLAIN (ANALYZE, BUFFERS) SELECT id,name,price FROM products WHERE category_id=5;
EXPLAIN (ANALYZE, BUFFERS) SELECT id,name,price FROM products WHERE category_id=5;
