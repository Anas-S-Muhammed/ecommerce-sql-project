-- =========================
-- BASIC QUERIES
-- =========================

SELECT * FROM customers;
SELECT * FROM products;

-- =========================
-- FILTERING
-- =========================

SELECT * 
FROM products
WHERE p_price > 1000;

-- =========================
-- SORTING + LIMIT
-- =========================

SELECT *
FROM products
ORDER BY p_price DESC
LIMIT 3;

-- =========================
-- GROUP BY (CATEGORY ANALYSIS)
-- =========================

SELECT p_category, COUNT(*) AS total_products
FROM products
GROUP BY p_category;

-- =========================
-- REVENUE PER CATEGORY
-- =========================

SELECT 
  p.p_category,
  SUM(oi.quantity * oi.price) AS revenue
FROM products p
JOIN order_items oi ON p.p_id = oi.product_id
GROUP BY p.p_category
ORDER BY revenue DESC;

-- =========================
-- TOP CUSTOMERS
-- =========================

SELECT 
  c.name,
  SUM(oi.quantity * oi.price) AS total_spent
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY c.name
ORDER BY total_spent DESC;