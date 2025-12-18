# Event Booking System - Complete Setup Guide

## Quick Start (5 minutes)

### Prerequisites
- Node.js v18+ installed
- PostgreSQL installed and running
- Flutter SDK installed (for mobile app)

---

## Backend Setup

### Step 1: Install Dependencies
```bash
cd event-booking-backend
npm install
```

### Step 2: Configure Database
```bash
# Copy environment template
cp .env.example .env
```

Edit `.env` file:
```env
DATABASE_URL="postgresql://username:password@localhost:5432/event_booking_db?schema=public"
PORT=3000
```

Replace:
- `username` with your PostgreSQL username
- `password` with your PostgreSQL password

### Step 3: Create Database
```bash
# Option 1: Using psql
psql -U postgres -c "CREATE DATABASE event_booking_db;"

# Option 2: Using your PostgreSQL GUI (pgAdmin, DBeaver, etc.)
```

### Step 4: Run Migrations
```bash
npm run migrate
```

This will create the `Event` and `Booking` tables.

### Step 5: Seed Sample Data
```bash
npm run seed
```

This creates 5 sample events.

### Step 6: Start the Server
```bash
npm run dev
```

You should see:
```
🚀 Server running on http://localhost:3000
```

### Step 7: Test the API
```bash
# Test health check
curl http://localhost:3000/health

# Get all events
curl http://localhost:3000/events

# Create a booking
curl -X POST http://localhost:3000/bookings \
  -H "Content-Type: application/json" \
  -d '{"eventId":"<EVENT_ID>","userEmail":"test@example.com"}'
```

---

## Frontend Setup

### Step 1: Navigate to Flutter Project
```bash
cd ../event-booking-flutter
```

### Step 2: Install Dependencies
```bash
flutter pub get
```

### Step 3: Update API URL (if needed)

If running on a physical device or emulator, you need to update the backend URL.

Edit `lib/services/api_service.dart:9`:

```dart
// For Android emulator
static const String baseUrl = 'http://10.0.2.2:3000';

// For iOS simulator
static const String baseUrl = 'http://localhost:3000';

// For physical device (replace with your computer's IP)
static const String baseUrl = 'http://192.168.1.100:3000';
```

To find your computer's IP:
```bash
# macOS/Linux
ifconfig | grep "inet "

# Windows
ipconfig
```

### Step 4: Run the App
```bash
# List available devices
flutter devices

# Run on specific device
flutter run -d <device_id>

# Or just run (Flutter will prompt you to choose)
flutter run
```

---

## Verification Checklist

### Backend ✓
- [ ] Server starts without errors
- [ ] `GET /events` returns 5 sample events
- [ ] Can create a booking with `POST /bookings`
- [ ] Available seats decrease after booking
- [ ] Can cancel a booking with `DELETE /bookings/:id`
- [ ] Available seats increase after cancellation

### Frontend ✓
- [ ] App launches successfully
- [ ] Email input screen appears
- [ ] Can enter email and continue
- [ ] Events load and display correctly
- [ ] Can tap "Book Now" on an event
- [ ] Confirmation dialog appears
- [ ] Booking succeeds and shows success message
- [ ] Event list refreshes with updated seats

---

## Troubleshooting

### Backend Issues

#### "Cannot connect to database"
```bash
# Check if PostgreSQL is running
pg_isready

# On macOS (if using Homebrew)
brew services start postgresql

# On Linux
sudo systemctl start postgresql
```

#### "Port 3000 already in use"
```bash
# Find and kill the process using port 3000
lsof -ti:3000 | xargs kill -9

# Or change the port in .env
PORT=3001
```

#### "Prisma migrations failed"
```bash
# Reset the database (WARNING: deletes all data)
npx prisma migrate reset

# Or manually drop and recreate
psql -U postgres -c "DROP DATABASE event_booking_db;"
psql -U postgres -c "CREATE DATABASE event_booking_db;"
npm run migrate
```

### Frontend Issues

#### "Connection refused" or "Failed to load events"
- Make sure backend is running on `http://localhost:3000`
- Check if the `baseUrl` in `api_service.dart` is correct
- For Android emulator, use `10.0.2.2` instead of `localhost`
- For physical devices, use your computer's local IP address

#### Flutter SDK not found
```bash
# Check Flutter installation
flutter doctor

# Update Flutter
flutter upgrade
```

---

## Project Structure Overview

```
Documents/Event/
├── event-booking-backend/          # Node.js Backend
│   ├── prisma/
│   │   └── schema.prisma           # Database schema
│   ├── src/
│   │   ├── index.js                # Express server
│   │   ├── routes/                 # API routes
│   │   ├── controllers/            # Business logic + transactions
│   │   └── seed.js                 # Sample data
│   ├── .env.example
│   ├── package.json
│   └── README.md
│
├── event-booking-flutter/          # Flutter Frontend
│   ├── lib/
│   │   ├── main.dart               # App entry
│   │   ├── models/                 # Data models
│   │   ├── services/               # API client
│   │   ├── screens/                # UI screens
│   │   └── widgets/                # Reusable components
│   ├── pubspec.yaml
│   └── README.md
│
├── MVP_DOCUMENTATION.md            # Complete technical docs
└── SETUP_GUIDE.md                  # This file
```

---

## Development Workflow

### Making Changes to the Database

1. Edit `prisma/schema.prisma`
2. Create a migration:
   ```bash
   npx prisma migrate dev --name add_new_field
   ```
3. Restart the server

### Adding a New API Endpoint

1. Create route in `src/routes/`
2. Create controller in `src/controllers/`
3. Register route in `src/index.js`
4. Test with curl or Postman

### Adding a New Flutter Screen

1. Create screen in `lib/screens/`
2. Add navigation from existing screen
3. Hot reload: Press `r` in terminal

---

## Production Deployment (Future)

### Backend
- Use environment variables for `DATABASE_URL`
- Enable CORS only for your frontend domain
- Add rate limiting
- Set up SSL/TLS
- Use a process manager (PM2)
- Deploy to: Heroku, Railway, Render, AWS, etc.

### Frontend
- Build release APK/IPA
- Update API URL to production backend
- Enable code obfuscation
- Deploy to Play Store / App Store

### Database
- Use managed PostgreSQL (AWS RDS, Supabase, etc.)
- Set up automated backups
- Enable connection pooling

---

## Next Steps (Beyond MVP)

1. **User Authentication**
   - Add JWT tokens
   - Implement refresh tokens
   - Add password reset flow

2. **My Bookings Screen**
   - Show user's bookings
   - Allow cancellation from UI
   - Add booking history

3. **Search & Filters**
   - Search events by title
   - Filter by date
   - Sort by different criteria

4. **Notifications**
   - Email confirmations
   - Booking reminders
   - Push notifications

5. **Admin Panel**
   - Create/edit events
   - View booking analytics
   - Manage users

---

## Support

For issues or questions:
1. Check `MVP_DOCUMENTATION.md` for technical details
2. Review backend README: `event-booking-backend/README.md`
3. Review frontend README: `event-booking-flutter/README.md`

---

## License

This is an MVP project for educational/demo purposes.
