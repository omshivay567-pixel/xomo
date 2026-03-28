const pool = require('../config/db');

exports.updateLocation = async (req,res)=>{
  const { barber_id, lat, lng } = req.body;

  await pool.query(
    "UPDATE barbers SET latitude=, longitude= WHERE id=",
    [lat,lng,barber_id]
  );

  res.json({msg:"Location updated"});
};
