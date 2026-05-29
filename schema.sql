-- =========================
-- CUSTOMERS TABLE
-- =========================
CREATE TABLE customers (
  customer_id SERIAL PRIMARY KEY,
  c_name TEXT NOT NULL,
  email TEXT UNIQUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =========================
-- PRODUCTS TABLE
-- =========================
CREATE TABLE products (
  p_id SERIAL PRIMARY KEY,
  p_name TEXT NOT NULL,
  p_category TEXT NOT NULL,
  p_price NUMERIC(10,2),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =========================
-- ORDERS TABLE
-- =========================
CREATE TABLE orders (
  order_id SERIAL PRIMARY KEY,
  customer_id INT REFERENCES customers(customer_id),
  status TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =========================
-- ORDER ITEMS TABLE
-- =========================
CREATE TABLE order_items (
  order_item_id SERIAL PRIMARY KEY,
  order_id INT REFERENCES orders(order_id),
  product_id INT REFERENCES products(p_id),
  quantity INT,
  price NUMERIC(10,2)
);