CREATE DATABASE xomo_db;

\c xomo_db;

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    phone VARCHAR(15) UNIQUE
);

CREATE TABLE barbers (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    is_available BOOLEAN DEFAULT TRUE
);

CREATE TABLE services (
    id SERIAL PRIMARY KEY,
    name VARCHAR(50),
    price DECIMAL
);

CREATE TABLE bookings (
    id SERIAL PRIMARY KEY,
    user_id INT REFERENCES users(id),
    barber_id INT REFERENCES barbers(id),
    service_id INT REFERENCES services(id),
    total_price DECIMAL,
    commission DECIMAL
);

CREATE OR REPLACE FUNCTION calc_commission()
RETURNS TRIGGER AS SilentlyContinue
BEGIN
    NEW.commission := NEW.total_price * 0.08;
    RETURN NEW;
END;
SilentlyContinue LANGUAGE plpgsql;

CREATE TRIGGER trg_commission
BEFORE INSERT ON bookings
FOR EACH ROW
EXECUTE FUNCTION calc_commission();

INSERT INTO services (name, price) VALUES
('Haircut',100),
('Shave',50);
