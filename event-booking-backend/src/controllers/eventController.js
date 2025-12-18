import { PrismaClient } from '@prisma/client';

const prisma = new PrismaClient();

/**
 * GET /events
 * Retrieves all events with their current availability
 */
export const getAllEvents = async (req, res) => {
  try {
    const events = await prisma.event.findMany({
      orderBy: {
        dateTime: 'asc'
      },
      select: {
        id: true,
        title: true,
        dateTime: true,
        capacity: true,
        availableSeats: true
      }
    });

    res.json(events);
  } catch (error) {
    console.error('Error fetching events:', error);
    res.status(500).json({ error: 'Failed to fetch events' });
  }
};
