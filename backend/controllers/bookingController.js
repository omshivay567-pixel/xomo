const pool = require('../config/db');

exports.createBooking = async (req, res) => {
  const { user_id, service_id, lat, lng } = req.body;

  // Step 1: Find nearest barber (1km)
  const barbers = await pool.query("SELECT * FROM barbers WHERE is_online=true");

  let selectedBarber = null;
  let minDist = 999;

  function dist(a,b,c,d){
    return Math.sqrt((a-c)**2 + (b-d)**2)*111;
  }

  barbers.rows.forEach(b=>{
    if(b.latitude && b.longitude){
      const d = dist(lat,lng,b.latitude,b.longitude);
      if(d < minDist && d <= 1){
        minDist = d;
        selectedBarber = b;
      }
    }
  });

  if(!selectedBarber){
    return res.status(404).json({msg:"No barber nearby"});
  }

  // Step 2: Get service price
  const service = await pool.query(
    "SELECT * FROM services WHERE id=",
    [service_id]
  );

  const price = service.rows[0].price;

  // Step 3: Create booking
  const booking = await pool.query(
    "INSERT INTO bookings (user_id, barber_id, service_id, total_price) VALUES (,,,) RETURNING *",
    [user_id, selectedBarber.id, service_id, price]
  );

  res.json({
    booking: booking.rows[0],
    barber: selectedBarber
  });
};
