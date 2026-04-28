-- Users
INSERT INTO Users (name, email, password, phone)
VALUES 
('Charan', 'charan@gmail.com', '1234', '9876543210'),
('Ravi', 'ravi@gmail.com', '1234', '9123456780');

-- Buses
INSERT INTO Buses (bus_name, total_seats, bus_type)
VALUES 
('Express 1', 40, 'AC'),
('Super Fast', 50, 'Non-AC');

-- Routes
INSERT INTO Routes (source, destination, fare)
VALUES 
('Hyderabad', 'Vijayawada', 500),
('Chennai', 'Bangalore', 700);

-- Seats
INSERT INTO Seats (bus_id, seat_number, status)
VALUES 
(1, 1, 'Available'),
(1, 2, 'Available'),
(2, 1, 'Available');

-- Bookings
INSERT INTO Bookings (user_id, route_id, bus_id, seat_id, booking_date, status)
VALUES 
(1, 1, 1, 1, NOW(), 'Confirmed');