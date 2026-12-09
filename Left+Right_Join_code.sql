ALTER TABLE Order_items 
DROP CONSTRAINT order_items_product_id_fkey;

INSERT INTO Order_items (Order_number, Product_ID, Quantity, Package)
VALUES 
(1011, 991, 3,  'Box'),
(1011, 992, 7,  'Pack'),
(1012, 993, 12, 'Bag'),
(1013, 994, 5,  'Box'),
(1014, 995, 9,  'Pack'),
(1015, 996, 15, 'Box');

-- Left Join
SELECT *
FROM Products p
LEFT JOIN Order_items oi ON p.Product_ID = oi.Product_ID
ORDER BY p.Product_ID;

-- Right Join
SELECT *
FROM Products p
RIGHT JOIN Order_items oi ON p.Product_ID = oi.Product_ID
ORDER BY oi.Order_number;

DELETE FROM Order_items 
WHERE Product_ID NOT IN (SELECT Product_ID FROM Products);

ALTER TABLE Order_items
ADD CONSTRAINT order_items_product_id_fkey
FOREIGN KEY (Product_ID) REFERENCES Products (Product_ID)
ON UPDATE CASCADE
ON DELETE CASCADE;
