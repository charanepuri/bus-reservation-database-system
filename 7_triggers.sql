DELIMITER $$

CREATE TRIGGER after_booking_insert
AFTER INSERT ON Bookings
FOR EACH ROW
BEGIN
    UPDATE Seats
    SET status = 'Booked'
    WHERE seat_id = NEW.seat_id;
END $$

DELIMITER ;