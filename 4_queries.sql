SELECT u.name, r.source, r.destination, b.bus_name, s.seat_number
FROM Bookings bk
JOIN Users u ON bk.user_id = u.user_id
JOIN Routes r ON bk.route_id = r.route_id
JOIN Buses b ON bk.bus_id = b.bus_id
JOIN Seats s ON bk.seat_id = s.seat_id;

--🎯 Available Seats
SELECT * FROM Seats
WHERE status = 'Available';

--🎯 Search Routes
SELECT * FROM Routes
WHERE source = 'Hyderabad' AND destination = 'Vijayawada';

