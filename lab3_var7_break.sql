ALTER TABLE Order_items 
DROP CONSTRAINT order_items_product_id_fkey;

INSERT INTO Order_items (Order_number, Product_ID, Quantity, Package)
VALUES 
(1011, 991, 3,  'Box'),
(1011, 992, 7,  'Pack'),
(1012, 993, 12, 'Bag');

-- left join
SELECT *
FROM Products
LEFT JOIN Order_items
    ON Products.Product_ID = Order_items.Product_ID
ORDER BY Products.Product_ID;

--right join
SELECT *
FROM Products
RIGHT JOIN Order_items
    ON Products.Product_ID = Order_items.Product_ID
ORDER BY Order_items.Product_ID;

DELETE FROM Order_items
WHERE Product_ID IN (991, 992, 993);


ALTER TABLE Order_items
ADD CONSTRAINT order_items_product_id_fkey
FOREIGN KEY (Product_ID)
REFERENCES Products (Product_ID)
ON UPDATE CASCADE
ON DELETE CASCADE;
