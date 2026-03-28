const crypto = require('crypto');

exports.verifyPayment = (req,res)=>{
  const { order_id, payment_id, signature } = req.body;

  const body = order_id + "|" + payment_id;

  const expected = crypto
    .createHmac('sha256', 'YOUR_SECRET')
    .update(body.toString())
    .digest('hex');

  if(expected === signature){
    res.json({status:"success"});
  } else {
    res.status(400).json({status:"failed"});
  }
};
