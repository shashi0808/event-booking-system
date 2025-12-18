# Event Booking System - Complete MVP

A full-stack event booking application with Flutter frontend and Node.js backend.

## 🚀 Quick Start

### Prerequisites
- Node.js v18+
- PostgreSQL (or Docker)
- Flutter SDK

### Backend Setup

```bash
cd event-booking-backend
npm install
cp .env.example .env
# Edit .env with your PostgreSQL credentials
npm run migrate
npm run seed
npm run dev
```

Backend runs on `http://localhost:3000`

### Frontend Setup

```bash
cd event-booking-flutter
flutter pub get
flutter run -d linux  # or -d chrome, -d android, -d ios
```

## 📚 Documentation

- [PROJECT_SUMMARY.md](PROJECT_SUMMARY.md) - High-level overview
- [MVP_DOCUMENTATION.md](MVP_DOCUMENTATION.md) - Complete technical documentation
- [SETUP_GUIDE.md](SETUP_GUIDE.md) - Detailed setup instructions
- [FILE_GUIDE.md](FILE_GUIDE.md) - What each file does

## 🎯 Features

- ✅ Event listing with real-time availability
- ✅ Book events (transaction-safe, prevents overbooking)
- ✅ View "My Bookings"
- ✅ Cancel bookings
- ✅ Email-based user identification
- ✅ Material 3 UI design

## 🛠️ Tech Stack

- **Frontend:** Flutter
- **Backend:** Node.js + Express
- **Database:** PostgreSQL
- **ORM:** Prisma

## 📡 API Endpoints

- `GET /events` - List all events
- `GET /bookings?email=...` - Get user bookings
- `POST /bookings` - Create booking
- `DELETE /bookings/:id` - Cancel booking

## 🔒 Concurrency Safety

Uses PostgreSQL transactions to prevent overbooking. See [MVP_DOCUMENTATION.md](MVP_DOCUMENTATION.md) for details.

## 📝 License

Educational/Demo Project
