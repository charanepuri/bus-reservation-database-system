CREATE INDEX idx_user ON Bookings(user_id);
CREATE INDEX idx_route_search ON Routes(source, destination);
CREATE INDEX idx_seat_status ON Seats(bus_id, status);