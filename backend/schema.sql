CREATE DATABASE haldia_logistics;

\c haldia_logistics;

-- লরি/ট্রাক লিস্টিং টেবিল
CREATE TABLE trucks (
    id SERIAL PRIMARY KEY,
    driver_name VARCHAR(100),
    driver_phone VARCHAR(20),
    truck_type VARCHAR(50) NOT NULL,
    from_location VARCHAR(100) NOT NULL,
    to_location VARCHAR(100) NOT NULL,
    departure_date DATE NOT NULL,
    time_window VARCHAR(50) NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    status VARCHAR(20) DEFAULT 'AVAILABLE'
);

-- বুকিং টেবিল
CREATE TABLE bookings (
    id SERIAL PRIMARY KEY,
    truck_id INT REFERENCES trucks(id),
    client_name VARCHAR(100),
    booking_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    advance_amount DECIMAL(10, 2) NOT NULL,
    status VARCHAR(20) DEFAULT 'CONFIRMED'
);

-- টেস্ট ডেটা ইন্সার্ট
INSERT INTO trucks (driver_name, driver_phone, truck_type, from_location, to_location, departure_date, time_window, price)
VALUES 
('Rajesh Kumar', '9876543210', '16 Ton Trailer', 'Haldia', 'Chennai', '2026-09-01', '06:00 AM - 10:00 AM', 45000.00),
('Amit Roy', '9123456789', '20 Ton Truck', 'Haldia', 'Mumbai', '2026-09-02', '10:00 AM - 02:00 PM', 55000.00);