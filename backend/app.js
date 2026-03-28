const express = require('express');
const app = express();

app.use(express.json());

app.use('/api/auth', require('./routes/authRoutes'));
app.use('/api/payment', require('./routes/paymentRoutes'));

app.use('/api/barbers', require('./routes/barberRoutes'));
app.use('/api/bookings', require('./routes/bookingRoutes'));
app.use('/api/location', require('./routes/locationRoutes'));

module.exports = app;
