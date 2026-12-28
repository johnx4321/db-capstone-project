USE LittleLemonDB;

-- Task 1: add a booking.
DROP PROCEDURE IF EXISTS AddBooking;
DELIMITER //
CREATE PROCEDURE AddBooking(
  IN booking_id INT,
  IN customer_id INT,
  IN booking_date DATE,
  IN table_number INT
)
BEGIN
  INSERT INTO Bookings (BookingID, CustomerID, BookingDate, TableNumber)
  VALUES (booking_id, customer_id, booking_date, table_number);

  SELECT 'New booking added' AS Confirmation;
END //
DELIMITER ;

-- Task 2: change the date of a booking.
DROP PROCEDURE IF EXISTS UpdateBooking;
DELIMITER //
CREATE PROCEDURE UpdateBooking(IN booking_id INT, IN booking_date DATE)
BEGIN
  UPDATE Bookings SET BookingDate = booking_date WHERE BookingID = booking_id;

  -- Checks the row, not ROW_COUNT(), which is 0 when the date is unchanged.
  IF EXISTS (SELECT 1 FROM Bookings WHERE BookingID = booking_id) THEN
    SELECT CONCAT('Booking ', booking_id, ' updated') AS Confirmation;
  ELSE
    SELECT CONCAT('Booking ', COALESCE(booking_id, 'NULL'), ' does not exist') AS Confirmation;
  END IF;
END //
DELIMITER ;

-- Task 3: cancel (delete) a booking.
DROP PROCEDURE IF EXISTS CancelBooking;
DELIMITER //
CREATE PROCEDURE CancelBooking(IN booking_id INT)
BEGIN
  DELETE FROM Bookings WHERE BookingID = booking_id;

  IF ROW_COUNT() > 0 THEN
    SELECT CONCAT('Booking ', booking_id, ' cancelled') AS Confirmation;
  ELSE
    SELECT CONCAT('Booking ', COALESCE(booking_id, 'NULL'), ' does not exist') AS Confirmation;
  END IF;
END //
DELIMITER ;

-- Demo: add booking 9, move it to another date, then cancel it.
CALL AddBooking(9, 3, '2022-12-30', 4);
CALL UpdateBooking(9, '2022-12-17');
SELECT BookingID, BookingDate, TableNumber, CustomerID FROM Bookings WHERE BookingID = 9;
CALL CancelBooking(9);

-- Manage a booking request: book the table if it is free on that date,
-- otherwise decline. AddValidBooking (booking_procedures.sql) does the check.
DROP PROCEDURE IF EXISTS ManageBooking;
CREATE PROCEDURE ManageBooking(IN booking_date DATE, IN table_number INT)
CALL AddValidBooking(booking_date, table_number);

-- Declined: table 5 is already booked on this date.
CALL ManageBooking('2022-10-10', 5);
