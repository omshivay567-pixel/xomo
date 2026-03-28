const express = require('express');
const router = express.Router();
const auth = require('../controllers/authController');

router.post('/send-otp', auth.sendOTP);

module.exports = router;
