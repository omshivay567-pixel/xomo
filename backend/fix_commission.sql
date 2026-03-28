CREATE OR REPLACE FUNCTION calc_commission()
RETURNS TRIGGER AS $
BEGIN
    NEW.commission := NEW.total_price * 0.08;
    RETURN NEW;
END;
$ LANGUAGE plpgsql;

DROP TRIGGER IF EXISTS trg_commission ON bookings;

CREATE TRIGGER trg_commission
BEFORE INSERT ON bookings
FOR EACH ROW
EXECUTE FUNCTION calc_commission();
