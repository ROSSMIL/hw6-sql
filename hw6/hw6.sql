/* HOMEWORK 6 */
USE northwind;

-- 1 & 2. Объединение заказов с указанием источника и фильтрацией пустых ID
SELECT id, employee_id, 'from orders' AS info 
FROM orders 
WHERE employee_id IS NOT NULL
UNION ALL
SELECT id, created_by AS employee_id, 'from purchase_orders' AS info 
FROM purchase_orders 
WHERE created_by IS NOT NULL;

-- 3. Детали заказов с методом оплаты
SELECT od.*, po.payment_method 
FROM order_details AS od
JOIN purchase_orders AS po ON od.order_id = po.id 
WHERE po.payment_method IS NOT NULL;

-- 4. Заказы и фамилии клиентов, по которым выставлены инвойсы
SELECT o.id AS order_id, c.last_name 
FROM orders AS o
JOIN customers AS c ON o.customer_id = c.id
JOIN invoices AS i ON o.id = i.order_id;

-- 5. Подсчет количества инвойсов для каждого клиента
/* 1. Соединяем таблицы клиентов, заказов и инвойсов
   2. Группируем по фамилии клиента
   3. Считаем количество записей инвойсов */
SELECT c.last_name, COUNT(i.id) AS invoice_count 
FROM customers AS c
JOIN orders AS o ON c.id = o.customer_id
JOIN invoices AS i ON o.id = i.order_id
GROUP BY c.last_name
ORDER BY invoice_count DESC;