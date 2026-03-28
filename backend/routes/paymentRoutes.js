const express = require('express');
const router = express.Router();
const pay = require('../controllers/paymentController');

router.post('/create', pay.createPayment);

module.exports = router;
