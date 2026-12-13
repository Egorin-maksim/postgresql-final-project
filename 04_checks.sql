
SELECT id,name,price FROM products WHERE id=1 OR name='Rollback Test Product';
BEGIN;
INSERT INTO products (category_id,name,price) VALUES (1,'Rollback Test Product',15000) RETURNING *;
UPDATE products SET price=20000 WHERE name='Rollback Test Product' RETURNING *;
DELETE FROM products WHERE name='Rollback Test Product' RETURNING *;

UPDATE products SET price=price+1000 WHERE id=1 RETURNING *;
ROLLBACK;
SELECT id,name,price FROM products WHERE id=1 OR name='Rollback Test Product';

BEGIN;
INSERT INTO products (category_id,name,price)
SELECT 1,'Commit Test Product',10000
WHERE NOT EXISTS (SELECT 1 FROM products WHERE name='Commit Test Product') RETURNING *;
COMMIT;
SELECT * FROM products WHERE name='Commit Test Product';

 INSERT INTO products (category_id,name,price) VALUES (1,'Invalid Price',-5000);


 INSERT INTO products (category_id,name,price) VALUES (999999,'Invalid Category',5000);
