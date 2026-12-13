BEGIN;
CREATE TABLE customers (
 id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
 name varchar(100) NOT NULL,
 email varchar(150) NOT NULL UNIQUE,
 phone varchar(20)
);
CREATE TABLE categories (
 id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
 name varchar(100) NOT NULL UNIQUE,
 description text
);
CREATE TABLE products (
 id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
 category_id integer NOT NULL REFERENCES categories(id),
 name varchar(150) NOT NULL,
 price numeric(12,2) NOT NULL CHECK (price >= 0),
 description text,
 in_stock boolean NOT NULL DEFAULT true
);
CREATE TABLE orders (
 id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
 customer_id integer NOT NULL REFERENCES customers(id),
 status varchar(30) NOT NULL DEFAULT 'pending' CHECK (status IN ('pending','paid','completed','cancelled')),
 created_at timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE order_items (
 order_id integer NOT NULL REFERENCES orders(id),
 product_id integer NOT NULL REFERENCES products(id),
 quantity integer NOT NULL CHECK (quantity > 0),
 price numeric(12,2) NOT NULL CHECK (price >= 0),
 PRIMARY KEY (order_id, product_id)
);
COMMIT;
