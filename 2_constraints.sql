-- CHECK constraints
ALTER TABLE Buses
ADD CHECK (total_seats BETWEEN 10 AND 60);

ALTER TABLE Routes
ADD CHECK (fare > 0);

ALTER TABLE Routes
ADD CHECK (source <> destination);

-- UNIQUE seat per bus
ALTER TABLE Seats
ADD CONSTRAINT unique_seat UNIQUE (bus_id, seat_number);