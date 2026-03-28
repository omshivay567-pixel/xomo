ALTER TABLE barbers 
ADD COLUMN latitude DECIMAL,
ADD COLUMN longitude DECIMAL,
ADD COLUMN is_online BOOLEAN DEFAULT TRUE;

ALTER TABLE bookings 
ADD COLUMN status VARCHAR(20) DEFAULT 'pending',
ADD COLUMN booking_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP;

-- Commission fix (always 8%)
CREATE OR REPLACE FUNCTION calc_commission()
RETURNS TRIGGER AS E:\XOMO\backend
BEGIN
    NEW.commission := NEW.total_price * 0.08;
    RETURN NEW;
END;
E:\XOMO\backend LANGUAGE plpgsql;

DROP TRIGGER IF EXISTS trg_commission ON bookings;

CREATE TRIGGER trg_commission
BEFORE INSERT ON bookings
FOR EACH ROW
EXECUTE FUNCTION calc_commission();
