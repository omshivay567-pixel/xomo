const Razorpay = require('razorpay');

const razorpay = new Razorpay({
  key_id: 'YOUR_KEY',
  key_secret: 'YOUR_SECRET'
});

exports.createPayment = async (req,res)=>{
  const { amount } = req.body;

  const order = await razorpay.orders.create({
    amount: amount * 100,
    currency: 'INR'
  });

  res.json(order);
};
