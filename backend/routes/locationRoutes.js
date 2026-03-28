const express = require('express');
const router = express.Router();
const loc = require('../controllers/locationController');

router.post('/update-location', loc.updateLocation);

module.exports = router;
