-- Create Database
CREATE DATABASE bus_reservation;
USE bus_reservation;

-- ======================
-- USERS TABLE
-- ======================
CREATE TABLE Users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(15),
    password VARCHAR(100)
);

-- ======================
-- ROUTES TABLE
-- ======================
CREATE TABLE Routes (
    route_id INT AUTO_INCREMENT PRIMARY KEY,
    source VARCHAR(100) NOT NULL,
    destination VARCHAR(100) NOT NULL,
    fare DECIMAL(10,2) NOT NULL,
    
    CHECK (source <> destination),
    CHECK (fare > 0)
);

-- ======================
-- BUSES TABLE
-- ======================
CREATE TABLE Buses (
    bus_id INT AUTO_INCREMENT PRIMARY KEY,
    bus_name VARCHAR(100),
    total_seats INT,
    bus_type VARCHAR(20),
    route_id INT NOT NULL,

    CHECK (total_seats BETWEEN 10 AND 60),

    FOREIGN KEY (route_id) REFERENCES Routes(route_id)
);

-- ======================
-- SEATS TABLE
-- ======================
CREATE TABLE Seats (
    seat_id INT AUTO_INCREMENT PRIMARY KEY,
    bus_id INT NOT NULL,
    seat_number INT NOT NULL,
    status VARCHAR(20) DEFAULT 'Available',

    UNIQUE (bus_id, seat_number),

    FOREIGN KEY (bus_id) REFERENCES Buses(bus_id)
);

-- ======================
-- BOOKINGS TABLE
-- ======================
CREATE TABLE Bookings (
    booking_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    seat_id INT NOT NULL,
    route_id INT NOT NULL,
    booking_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(20) DEFAULT 'Confirmed',

    FOREIGN KEY (user_id) REFERENCES Users(user_id),
    FOREIGN KEY (seat_id) REFERENCES Seats(seat_id),
    FOREIGN KEY (route_id) REFERENCES Routes(route_id)
);