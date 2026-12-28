USE LittleLemonDB;

-- Task 1: show the maximum ordered quantity.
DROP PROCEDURE IF EXISTS GetMaxQuantity;
CREATE PROCEDURE GetMaxQuantity()
SELECT MAX(Quantity) AS `Max Quantity in Order` FROM Orders;

CALL GetMaxQuantity();

-- Task 2: order details for one customer.
-- A prepared statement lasts only for the current connection.
PREPARE GetOrderDetail FROM
  'SELECT OrderID, Quantity, TotalCost AS Cost FROM Orders WHERE CustomerID = ?';

SET @id = 1;
EXECUTE GetOrderDetail USING @id;

-- Task 3: delete an order by its id.
DROP PROCEDURE IF EXISTS CancelOrder;
DELIMITER //
CREATE PROCEDURE CancelOrder(IN cancel_id INT)
BEGIN
  DELETE FROM Orders WHERE OrderID = cancel_id;
  IF ROW_COUNT() > 0 THEN
    SELECT CONCAT('Order ', cancel_id, ' is cancelled') AS Confirmation;
  ELSE
    SELECT CONCAT('Order ', COALESCE(cancel_id, 'NULL'), ' does not exist') AS Confirmation;
  END IF;
END //
DELIMITER ;

-- Demo: ROLLBACK restores the order. To cancel one for good, run only the CALL.
START TRANSACTION;
CALL CancelOrder(5);
ROLLBACK;
