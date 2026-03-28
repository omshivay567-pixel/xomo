exports.sendOTP = async (req, res) => {
  const { phone } = req.body;

  const otp = Math.floor(1000 + Math.random() * 9000);

  // Twilio disabled for now
  res.json({ otp });
};
