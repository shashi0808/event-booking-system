import express from 'express';
import { createBooking, deleteBooking, getUserBookings } from '../controllers/bookingController.js';

const router = express.Router();

// GET /bookings?email=user@example.com - Get user's bookings
router.get('/', getUserBookings);

// POST /bookings - Create a new booking
router.post('/', createBooking);

// DELETE /bookings/:id - Cancel a booking
router.delete('/:id', deleteBooking);

export default router;
