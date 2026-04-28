--Book Ticket Procedure

DELIMITER $$

CREATE PROCEDURE BookTicket(
    IN p_user_id INT,
    IN p_route_id INT,
    IN p_bus_id INT,
    IN p_seat_id INT
)
BEGIN
    DECLARE seat_status VARCHAR(20);

    START TRANSACTION;

    -- Check seat availability
    SELECT status INTO seat_status
    FROM Seats
    WHERE seat_id = p_seat_id
    FOR UPDATE;

    IF seat_status = 'Available' THEN
        
        -- Update seat
        UPDATE Seats
        SET status = 'Booked'
        WHERE seat_id = p_seat_id;

        -- Insert booking
        INSERT INTO Bookings (user_id, route_id, bus_id, seat_id, booking_date, status)
        VALUES (p_user_id, p_route_id, p_bus_id, p_seat_id, NOW(), 'Confirmed');

        COMMIT;

    ELSE
        ROLLBACK;
    END IF;

END $$

DELIMITER ;

CALL BookTicket(1, 1, 1, 2);



--Cancel Ticket Procedure
DELIMITER $$

CREATE PROCEDURE CancelTicket(
    IN p_booking_id INT
)
BEGIN
    DECLARE seat INT;

    START TRANSACTION;

    -- Get seat id
    SELECT seat_id INTO seat
    FROM Bookings
    WHERE booking_id = p_booking_id;

    -- Update booking
    UPDATE Bookings
    SET status = 'Cancelled'
    WHERE booking_id = p_booking_id;

    -- Free seat
    UPDATE Seats
    SET status = 'Available'
    WHERE seat_id = seat;

    COMMIT;

END $$

DELIMITER ;