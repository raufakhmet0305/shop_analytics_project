-- ============================================================
-- 1. БАЗОВЫЕ ВЫБОРКИ
-- ============================================================

-- 1. Все товары
SELECT * FROM products;

-- 2. Все категории 
SELECT name FROM categories;

-- 3. Самый дорогой товар
SELECT * FROM products
ORDER BY price DESC
LIMIT 1;

-- 4. Самый дешевый товар
SELECT * FROM products
ORDER BY price ASC
LIMIT 1;

-- 5. Товары дороже 50 000
SELECT * FROM products
WHERE price > 50000;

-- 6. Первые 10 продаж по дате
SELECT * FROM sales
ORDER BY sale_date
LIMIT 10;

-- 7. Продажи, где количество > 3
SELECT * FROM sales
WHERE quantity > 3;

-- 8. Чеки больше 100 000
SELECT * FROM sales
WHERE total_amount > 100000;

-- 9. Товары с "Книга" в названии
SELECT * FROM products
WHERE name LIKE '%Книга%';

-- 10. Продажи за конкретную дату
SELECT * FROM sales
WHERE DATE(sale_date) = '2023-05-15';



-- ============================================================
-- 2. АГРЕГАТНЫЕ ФУНКЦИИ
-- ============================================================

-- 11. Количество категорий
SELECT COUNT(*) FROM categories;

-- 12. Количество товаров
SELECT COUNT(*) FROM products;

-- 13. Средняя цена товаров
SELECT AVG(price) FROM products;

-- 14. Общая выручка
SELECT SUM(total_amount) FROM sales;

-- 15. Максимальный чек
SELECT MAX(total_amount) FROM sales;

-- 16. Минимальный чек
SELECT MIN(total_amount) FROM sales;

-- 17. Общее количество проданных товаров
SELECT SUM(quantity) FROM sales;



-- ============================================================
-- 3. GROUP BY (АНАЛИТИКА)
-- ============================================================

-- 18. Продажи по товару (количество)
SELECT product_id, SUM(quantity)
FROM sales
GROUP BY product_id;

-- 19. Выручка по товару
SELECT product_id, SUM(total_amount)
FROM sales
GROUP BY product_id;

-- 20. Товары с выручкой > 1 000 000
SELECT product_id, SUM(total_amount) AS revenue
FROM sales
GROUP BY product_id
HAVING SUM(total_amount) > 1000000;

-- 21. Количество продаж по дням
SELECT DATE(sale_date) AS day, COUNT(*)
FROM sales
GROUP BY DATE(sale_date);

-- 22. День с максимальной выручкой
SELECT DATE(sale_date) AS day, SUM(total_amount) AS revenue
FROM sales
GROUP BY DATE(sale_date)
ORDER BY revenue DESC
LIMIT 1;



-- ============================================================
-- 4. JOIN (СВЯЗИ ТАБЛИЦ)
-- ============================================================

-- 23. Товары + категории
SELECT p.name, c.name
FROM products p
JOIN categories c
ON p.category_id = c.category_id;

-- 24. Продажи с названием товара
SELECT s.sale_id, p.name, s.total_amount
FROM sales s
JOIN products p
ON s.product_id = p.product_id;

-- 25. Выручка по категориям
SELECT c.name, SUM(s.total_amount)
FROM sales s
JOIN products p ON s.product_id = p.product_id
JOIN categories c ON p.category_id = c.category_id
GROUP BY c.name;

-- 26. Категория с самым высоким средним чеком
SELECT c.name, AVG(s.total_amount) AS avg_check
FROM sales s
JOIN products p ON s.product_id = p.product_id
JOIN categories c ON p.category_id = c.category_id
GROUP BY c.name
ORDER BY avg_check DESC
LIMIT 1;

-- 27. Полная информация о продажах
SELECT s.sale_date, p.name, c.name, s.total_amount
FROM sales s
JOIN products p ON s.product_id = p.product_id
JOIN categories c ON p.category_id = c.category_id;

-- 28. Товары, которые не продавались
SELECT p.name
FROM products p
LEFT JOIN sales s
ON p.product_id = s.product_id
WHERE s.sale_id IS NULL;



-- ============================================================
-- 5. ПОДЗАПРОСЫ
-- ============================================================

-- 29. Товары дороже средней цены
SELECT *
FROM products
WHERE price > (
    SELECT AVG(price)
    FROM products
);

-- 30. ТОП-3 товара по выручке
SELECT p.name, c.name, SUM(s.total_amount) AS revenue
FROM sales s
JOIN products p ON s.product_id = p.product_id
JOIN categories c ON p.category_id = c.category_id
GROUP BY p.name, c.name
ORDER BY revenue DESC
LIMIT 3;


