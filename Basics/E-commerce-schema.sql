-- CREATE databaseecommerce;
-- 
-- USE ecommerce;

-- TABLES

CREATE TABLE customers (
    customer_id INT NOT NULL PRIMARY KEY,
    first_name VARCHAR(30) NOT NULL,
    last_name VARCHAR(40) NOT NULL,
    email VARCHAR(40) UNIQUE,
    phone_number VARCHAR(15) UNIQUE,
    account_created TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE address (
    address_id INT PRIMARY KEY,
    street VARCHAR(100),
    city VARCHAR(100) NOT NULL,
    state VARCHAR(70) NOT NULL,
    postal_code VARCHAR(20),
    country VARCHAR(70) NOT NULL,
    address_type VARCHAR(30)
);

CREATE TABLE customers_address_link (
    customer_id INT NOT NULL,
    address_id INT NOT NULL,
    PRIMARY KEY (customer_id, address_id),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (address_id) REFERENCES address(address_id)
);

CREATE TABLE product_categories (
    category_id INT PRIMARY KEY,
    category_name VARCHAR(60) UNIQUE,
    category_description VARCHAR(200)
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    category_id INT,
    product_name VARCHAR(70) UNIQUE,
    product_description VARCHAR(255),
    product_price DECIMAL(10,2) CHECK (product_price > 0),
    inventory INT CHECK (inventory >= 0),
    FOREIGN KEY (category_id) REFERENCES product_categories(category_id)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    shipping_date TIMESTAMP,
    order_status VARCHAR(50),
    order_total DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_details (
    orderdetails_id INT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    product_quantity INT,
    price_per_unit DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

CREATE TABLE payments (
    payment_id INT PRIMARY KEY,
    order_id INT NOT NULL,
    payment_date TIMESTAMP,
    amount DECIMAL(10,2),
    payment_method VARCHAR(70),
    status VARCHAR(50),
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
);


-- TRIGGERS

-- Automatically update last_updated

CREATE TRIGGER update_last_updated_trigger
BEFORE UPDATE ON customers
FOR EACH ROW
SET NEW.last_updated = CURRENT_TIMESTAMP;


-- Reduce product inventory after order placement

CREATE TRIGGER order_placed
AFTER INSERT ON order_details
FOR EACH ROW
UPDATE products
SET inventory = inventory - NEW.product_quantity
WHERE product_id = NEW.product_id;


-- INDEXES

CREATE INDEX idx_product_name
ON products(product_name, inventory);

CREATE INDEX idx_state
ON address(state);

CREATE INDEX idx_email
ON customers(first_name, last_name, email);


-- VIEWS

CREATE OR REPLACE VIEW product_inventory AS
SELECT
    product_name,
    inventory
FROM products;


CREATE OR REPLACE VIEW order_details_view AS
SELECT
    o.order_id,
    o.order_date,
    p.product_name,
    od.product_quantity,
    od.price_per_unit,
    (od.price_per_unit * od.product_quantity) AS total_price
FROM orders o
JOIN order_details od
    ON o.order_id = od.order_id
JOIN products p
    ON od.product_id = p.product_id;


CREATE OR REPLACE VIEW customers_details AS
SELECT DISTINCT
    c.customer_id,
    c.first_name,
    c.last_name,
    c.email,
    c.phone_number,
    a.city,
    a.country
FROM customers c
JOIN customers_address_link ca
    ON c.customer_id = ca.customer_id
JOIN address a
    ON a.address_id = ca.address_id;

show tables;