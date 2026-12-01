
-- ЛАБОРАТОРНАЯ РАБОТА №3: МЕЖТАБЛИЧНЫЕ СВЯЗИ
-- Вариант 7: Товары (Products) и Содержимое заказов (Order_items)





--  Удаление ограничения внешнего ключа
ALTER TABLE Order_items 
DROP CONSTRAINT order_items_product_id_fkey;

--  Добавление 6 записей, нарушающих ссылочную целостность (товаров 991..996 нет в Products)
INSERT INTO Order_items (Order_number, Product_ID, Quantity, Package)
VALUES 
(1011, 991, 3,  'Box'),
(1011, 992, 7,  'Pack'),
(1012, 993, 12, 'Bag'),
(1013, 994, 5,  'Box'),
(1014, 995, 9,  'Pack'),
(1015, 996, 15, 'Box');



--Левостороннее соединение

SELECT *
FROM Products p
LEFT JOIN Order_items oi ON p.Product_ID = oi.Product_ID
ORDER BY p.Product_ID;


--Правостороннее соединение

SELECT *
FROM Products p
RIGHT JOIN Order_items oi ON p.Product_ID = oi.Product_ID
ORDER BY oi.Order_number;


-- Full join
SELECT *
FROM Products p
FULL JOIN Order_items oi ON p.Product_ID = oi.Product_ID
ORDER BY p.Product_ID;


-- Симметричное соединение для сравнения
-- Выводит только те строки, где товар есть в каталоге и он заказан (без [null]). INNER

SELECT *
FROM Products p
INNER JOIN Order_items oi ON p.Product_ID = oi.Product_ID
ORDER BY p.Product_ID;


-- Выявление нарушений ссылочной целостности
-- Показывает только 6 ошибочных записей из заказов, которых нет в Products.

SELECT oi.Order_number, oi.Product_ID AS missing_product_id, oi.Quantity, oi.Package
FROM Products p
RIGHT JOIN Order_items oi ON p.Product_ID = oi.Product_ID
WHERE p.Product_ID IS NULL;


-- Удаляем 6 некорректных записей
DELETE FROM Order_items 
WHERE Product_ID NOT IN (SELECT Product_ID FROM Products);

-- Возвращаем внешний ключ на место
ALTER TABLE Order_items
ADD CONSTRAINT order_items_product_id_fkey
FOREIGN KEY (Product_ID) REFERENCES Products (Product_ID)
ON UPDATE CASCADE
ON DELETE CASCADE;
