const express = require('express');
const cors = require('cors');
const db = require('./db');
require('dotenv').config();

const app = express();
app.use(cors());
app.use(express.json());

// ১. RedBus-স্টাইল রুট সার্চ API
app.get('/api/trucks/search', async (req, res) => {
  const { from, to, date } = req.query;
  try {
    const result = await db.query(
      'SELECT * FROM trucks WHERE LOWER(from_location) = LOWER($1) AND LOWER(to_location) = LOWER($2) AND departure_date = $3 AND status = $4',
      [from, to, date, 'AVAILABLE']
    );
    res.json({ success: true, count: result.rows.length, data: result.rows });
  } catch (err) {
    res.status(500).json({ success: false, error: err.message });
  }
});

// ২. ক্যানসেলেশন পলিসি ও রিফান্ড API (৩ দিন আগে ক্যানসেল লজিক)
app.post('/api/bookings/cancel', async (req, res) => {
  const { bookingId, cancelledBy } = req.body;

  try {
    const bookingQuery = await db.query(
      'SELECT b.*, t.departure_date, b.advance_amount FROM bookings b JOIN trucks t ON b.truck_id = t.id WHERE b.id = $1',
      [bookingId]
    );

    if (bookingQuery.rows.length === 0) {
      return res.status(404).json({ success: false, message: 'Booking not found' });
    }

    const booking = bookingQuery.rows[0];
    const departureDate = new Date(booking.departure_date);
    const currentDate = new Date();
    
    // ৩ দিন আগের ব্যবধান হিসাব
    const diffTime = departureDate - currentDate;
    const diffDays = Math.ceil(diffTime / (1000 * 60 * 60 * 24));

    let refundAmount = 0;

    if (cancelledBy === 'CLIENT') {
      if (diffDays >= 3) {
        refundAmount = booking.advance_amount * 0.60; // ৬০% রিফান্ড
      } else {
        refundAmount = 0; // ৩ দিনের কম সময় থাকলে ০%
      }
    } else if (cancelledBy === 'DRIVER') {
      refundAmount = booking.advance_amount; // ১০০% ফ্রেইট রিফান্ড
    }

    await db.query('UPDATE bookings SET status = $1 WHERE id = $2', ['CANCELLED', bookingId]);

    res.json({
      success: true,
      cancelledBy,
      refundAmount,
      message: `Booking cancelled successfully. Refund: ₹${refundAmount}`,
    });
  } catch (err) {
    res.status(500).json({ success: false, error: err.message });
  }
});

const PORT = process.env.PORT || 5000;
app.listen(PORT, () => console.log(`Server running on port ${PORT}`));