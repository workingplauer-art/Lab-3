SELECT *
FROM Products
LEFT JOIN Order_items
    ON Products.Product_ID = Order_items.Product_ID
ORDER BY Products.Product_ID;

SELECT *
FROM Products
RIGHT JOIN Order_items
    ON Products.Product_ID = Order_items.Product_ID
ORDER BY Order_items.Product_ID;
