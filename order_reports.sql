USE LittleLemonDB;

-- Task 1: virtual table of all orders with a quantity greater than 2.
CREATE OR REPLACE VIEW OrdersView AS
SELECT OrderID, Quantity, TotalCost AS Cost
FROM Orders
WHERE Quantity > 2;

SELECT * FROM OrdersView;

-- Task 2: customers with orders that cost more than $150, lowest cost first.
SELECT
  Customers.CustomerID,
  Customers.FullName,
  Orders.OrderID,
  Orders.TotalCost AS Cost,
  Menus.MenuName,
  MenuItems.ItemName,
  MenuItems.Category
FROM Customers
INNER JOIN Orders ON Orders.CustomerID = Customers.CustomerID
INNER JOIN Menus ON Menus.MenuID = Orders.MenuID
INNER JOIN MenuItems ON MenuItems.MenuItemsID = Menus.MenuItemsID
WHERE Orders.TotalCost > 150
ORDER BY Orders.TotalCost, Orders.OrderID;

-- Task 3: menus with any order quantity greater than 2.
-- DISTINCT because a menu has one row per item it offers.
SELECT DISTINCT MenuName
FROM Menus
WHERE MenuID = ANY (
  SELECT MenuID
  FROM Orders
  WHERE Quantity > 2
);
