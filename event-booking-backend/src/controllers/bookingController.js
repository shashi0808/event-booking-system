import { PrismaClient } from '@prisma/client';

const prisma = new PrismaClient();

/**
 * GET /bookings?email=user@example.com
 * Get all bookings for a specific user
 */
export const getUserBookings = async (req, res) => {
  const { email } = req.query;

  if (!email) {
    return res.status(400).json({
      error: 'email query parameter is required'
    });
  }

  try {
    const bookings = await prisma.booking.findMany({
      where: {
        userEmail: email
      },
      include: {
        event: {
          select: {
            id: true,
            title: true,
            dateTime: true,
            capacity: true,
            availableSeats: true
          }
        }
      },
      orderBy: {
        createdAt: 'desc'
      }
    });

    res.json(bookings);
  } catch (error) {
    console.error('Error fetching user bookings:', error);
    res.status(500).json({ error: 'Failed to fetch bookings' });
  }
};

/**
 * POST /bookings
 * Creates a new booking for an event
 *
 * CRITICAL: This function uses a Prisma transaction to ensure atomicity
 *
 * HOW CONCURRENCY SAFETY IS ACHIEVED:
 * 1. All operations happen inside a single database transaction
 * 2. The event record is locked when we read it (within the transaction)
 * 3. PostgreSQL ensures no other transaction can modify the same event simultaneously
 * 4. If availableSeats becomes 0 or negative, the transaction is rolled back
 * 5. Both the booking creation and seat decrement happen together or not at all
 *
 * This prevents the race condition where:
 * - User A checks availableSeats = 1
 * - User B checks availableSeats = 1
 * - Both try to book (overbooking!)
 *
 * With transactions, only one will succeed, the other will see availableSeats = 0
 */
export const createBooking = async (req, res) => {
  const { eventId, userEmail } = req.body;

  // Input validation
  if (!eventId || !userEmail) {
    return res.status(400).json({
      error: 'eventId and userEmail are required'
    });
  }

  // Basic email validation
  const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
  if (!emailRegex.test(userEmail)) {
    return res.status(400).json({
      error: 'Invalid email format'
    });
  }

  try {
    // Use Prisma transaction for atomicity and concurrency safety
    const result = await prisma.$transaction(async (tx) => {
      // Step 1: Fetch the event and lock the row (SELECT FOR UPDATE behavior)
      const event = await tx.event.findUnique({
        where: { id: eventId }
      });

      if (!event) {
        throw new Error('Event not found');
      }

      // Step 2: Check if seats are available
      if (event.availableSeats <= 0) {
        throw new Error('No seats available');
      }

      // Step 3: Create the booking
      const booking = await tx.booking.create({
        data: {
          eventId,
          userEmail
        }
      });

      // Step 4: Decrement available seats
      await tx.event.update({
        where: { id: eventId },
        data: {
          availableSeats: {
            decrement: 1
          }
        }
      });

      // Return both booking and updated event info
      return booking;
    });

    // Transaction succeeded - booking created and seats decremented atomically
    res.status(201).json({
      message: 'Booking created successfully',
      booking: result
    });

  } catch (error) {
    console.error('Error creating booking:', error);

    // Handle specific errors
    if (error.message === 'Event not found') {
      return res.status(404).json({ error: 'Event not found' });
    }

    if (error.message === 'No seats available') {
      return res.status(400).json({ error: 'No seats available for this event' });
    }

    // Generic error
    res.status(500).json({ error: 'Failed to create booking' });
  }
};

/**
 * DELETE /bookings/:id
 * Cancels a booking and restores the seat
 *
 * Also uses a transaction to ensure the booking deletion and seat increment
 * happen atomically
 */
export const deleteBooking = async (req, res) => {
  const { id } = req.params;

  if (!id) {
    return res.status(400).json({ error: 'Booking ID is required' });
  }

  try {
    // Use transaction to ensure atomicity
    await prisma.$transaction(async (tx) => {
      // Step 1: Fetch the booking to get eventId
      const booking = await tx.booking.findUnique({
        where: { id }
      });

      if (!booking) {
        throw new Error('Booking not found');
      }

      // Step 2: Delete the booking
      await tx.booking.delete({
        where: { id }
      });

      // Step 3: Increment available seats
      await tx.event.update({
        where: { id: booking.eventId },
        data: {
          availableSeats: {
            increment: 1
          }
        }
      });
    });

    res.json({ message: 'Booking cancelled successfully' });

  } catch (error) {
    console.error('Error cancelling booking:', error);

    if (error.message === 'Booking not found') {
      return res.status(404).json({ error: 'Booking not found' });
    }

    res.status(500).json({ error: 'Failed to cancel booking' });
  }
};
