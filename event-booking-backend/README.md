# Event Booking Backend - MVP

A simple event booking system backend built with Node.js, Express, PostgreSQL, and Prisma.

## Setup Instructions

### Prerequisites
- Node.js (v18 or higher)
- PostgreSQL (running locally or remote)

### Installation

1. Install dependencies:
```bash
npm install
```

2. Set up environment variables:
```bash
cp .env.example .env
```

Edit `.env` and update the DATABASE_URL with your PostgreSQL credentials:
```
DATABASE_URL="postgresql://username:password@localhost:5432/event_booking_db?schema=public"
```

3. Run database migrations:
```bash
npm run migrate
```

4. Seed the database with sample events:
```bash
npm run seed
```

5. Start the server:
```bash
npm run dev
```

The API will be available at `http://localhost:3000`

## API Endpoints

### GET /events
Get all events

**Response:**
```json
[
  {
    "id": "uuid",
    "title": "Tech Conference 2025",
    "dateTime": "2025-03-15T09:00:00Z",
    "capacity": 100,
    "availableSeats": 95
  }
]
```

### POST /bookings
Create a new booking

**Request Body:**
```json
{
  "eventId": "event-uuid",
  "userEmail": "user@example.com"
}
```

**Response:**
```json
{
  "message": "Booking created successfully",
  "booking": {
    "id": "booking-uuid",
    "eventId": "event-uuid",
    "userEmail": "user@example.com",
    "createdAt": "2025-01-20T10:00:00Z"
  }
}
```

### DELETE /bookings/:id
Cancel a booking

**Response:**
```json
{
  "message": "Booking cancelled successfully"
}
```

## Concurrency Safety

The booking system uses PostgreSQL transactions via Prisma to prevent overbooking:

- All booking operations happen inside a database transaction
- Seat availability check and decrement are atomic
- If multiple users try to book the last seat simultaneously, only one will succeed
- The transaction ensures data consistency even under high concurrency
