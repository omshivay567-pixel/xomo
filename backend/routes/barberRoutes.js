const express = require('express');
const router = express.Router();
const barber = require('../controllers/barberController');

router.get('/nearby', barber.getNearbyBarbers);

module.exports = router;
