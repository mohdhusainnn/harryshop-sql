USE harryshop;

-- 4.Analysis Queries

-- A.Total Revenue:
SELECT SUM(amount) AS total_revenue
FROM payments;

-- B.Revenue by Product:
SELECT p.product_name, SUM(oi.quantity* p.price) AS revenue
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
JOIN orders o ON oi.order_id = o.order_id
WHERE o.order_status = 'Delivered'
GROUP BY p.product_name
ORDER BY revenue DESC;

-- C.Best Selling Products:
SELECT p.product_name, SUM(oi.quantity) AS total_sold
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_sold DESC;

-- D.Cancelled Orders Count:
SELECT COUNT(*) AS cancelled_orders
FROM orders
WHERE order_status = 'Cancelled';