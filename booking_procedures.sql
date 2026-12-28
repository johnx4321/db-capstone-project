USE LittleLemonDB;

-- Task 1: add the booking records.
-- The last line lets this script be run again without a duplicate error.
INSERT INTO Bookings (BookingID, BookingDate, TableNumber, CustomerID) VALUES
  (1, '2022-10-10', 5, 1),
  (2, '2022-11-12', 3, 3),
  (3, '2022-10-11', 2, 2),
  (4, '2022-10-13', 2, 1)
ON DUPLICATE KEY UPDATE BookingID = Bookings.BookingID;

SELECT BookingID, BookingDate, TableNumber, CustomerID FROM Bookings ORDER BY BookingID;

-- Task 2: check whether a table is already booked on a date.
DROP PROCEDURE IF EXISTS CheckBooking;
DELIMITER //
CREATE PROCEDURE CheckBooking(IN booking_date DATE, IN table_number INT)
BEGIN
  DECLARE is_booked BOOLEAN;

  SELECT EXISTS (
    SELECT 1 FROM Bookings
    WHERE BookingDate = booking_date AND TableNumber = table_number
  ) INTO is_booked;

  SELECT CONCAT('Table ', table_number,
                IF(is_booked, ' is already booked', ' is available')) AS `Booking status`;
END //
DELIMITER ;

CALL CheckBooking('2022-11-12', 3);

-- Task 3: add a booking, or roll back if the table is already taken.
-- The unique index on (BookingDate, TableNumber) detects the clash (error 1062),
-- so two people booking at the same moment cannot both succeed.
DROP PROCEDURE IF EXISTS AddValidBooking;
DELIMITER //
CREATE PROCEDURE AddValidBooking(IN booking_date DATE, IN table_number INT)
BEGIN
  DECLARE is_booked BOOLEAN DEFAULT FALSE;
  DECLARE CONTINUE HANDLER FOR 1062 SET is_booked = TRUE;
  DECLARE EXIT HANDLER FOR SQLEXCEPTION
  BEGIN
    ROLLBACK;
    RESIGNAL;
  END;

  START TRANSACTION;

  INSERT INTO Bookings (BookingDate, TableNumber)
  VALUES (booking_date, table_number);

  IF is_booked THEN
    ROLLBACK;
    SELECT CONCAT('Table ', table_number, ' is already booked - booking cancelled') AS `Booking status`;
  ELSE
    COMMIT;
    SELECT CONCAT('Table ', table_number, ' is booked for ', booking_date) AS `Booking status`;
  END IF;
END //
DELIMITER ;

-- Declined: table 5 is already booked on this date.
CALL AddValidBooking('2022-10-10', 5);

-- Accepted (adds a real booking), so it is left commented out:
-- CALL AddValidBooking('2022-12-17', 6);
