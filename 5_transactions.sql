START TRANSACTION;

-- Lock seat
SELECT * FROM Seats WHERE seat_id = 2 FOR UPDATE;

-- Update seat status
UPDATE Seats
SET status = 'Booked'
WHERE seat_id = 2;

-- Add booking
INSERT INTO Bookings (user_id, route_id, bus_id, seat_id, booking_date, status)
VALUES (2, 1, 1, 2, NOW(), 'Confirmed');

COMMIT;