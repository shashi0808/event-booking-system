# File Guide - What Each File Does

Quick reference guide to understand the purpose of every file in the project.

---

## 📘 Documentation Files (Start Here!)

### `/README.md`
**Purpose:** Main project overview and entry point
**Read this:** When you first open the project
**Contains:**
- Quick start guide
- Feature overview
- Links to all other documentation

### `/SETUP_GUIDE.md`
**Purpose:** Step-by-step setup instructions
**Read this:** When setting up the project for the first time
**Contains:**
- Installation steps
- Configuration guide
- Troubleshooting tips
- Development workflow

### `/MVP_DOCUMENTATION.md`
**Purpose:** Complete technical documentation
**Read this:** When you want to understand the architecture deeply
**Contains:**
- End-to-end system flow
- Concurrency safety explanation
- Architecture decisions
- Real-world scenarios

### `/PROJECT_SUMMARY.md`
**Purpose:** High-level project overview
**Read this:** For a quick understanding of the entire system
**Contains:**
- File structure overview
- API reference
- Code quality highlights
- Success criteria

### `/FILE_GUIDE.md` (this file)
**Purpose:** Index of all files with descriptions
**Read this:** To understand what each file does

---

## 🔧 Backend Files

### Configuration & Setup

#### `/event-booking-backend/package.json`
**Purpose:** Node.js project configuration
**Contains:**
- Dependencies (Express, Prisma, CORS)
- Scripts (dev, migrate, seed)
- Project metadata

#### `/event-booking-backend/.env.example`
**Purpose:** Environment variable template
**Contains:**
- DATABASE_URL format
- PORT configuration
**Action needed:** Copy to `.env` and fill in your PostgreSQL credentials

#### `/event-booking-backend/.gitignore`
**Purpose:** Git ignore rules
**Contains:**
- node_modules/
- .env (keeps credentials secret)
- Build artifacts

#### `/event-booking-backend/README.md`
**Purpose:** Backend-specific documentation
**Contains:**
- API endpoints
- Setup instructions
- Database configuration

---

### Database

#### `/event-booking-backend/prisma/schema.prisma`
**Purpose:** Database schema definition
**Contains:**
- Event model (id, title, dateTime, capacity, availableSeats)
- Booking model (id, eventId, userEmail, createdAt)
- Relationships between models
- PostgreSQL configuration

**Key concepts:**
- Defines database structure
- Generates Prisma Client for type-safe queries
- Manages migrations

---

### Application Core

#### `/event-booking-backend/src/index.js`
**Purpose:** Express server setup and entry point
**Contains:**
- Express app initialization
- CORS middleware
- Route registration
- Error handling middleware
- Server startup logic

**This is the file that runs when you do:** `npm run dev`

---

### Routes (URL → Controller mapping)

#### `/event-booking-backend/src/routes/eventRoutes.js`
**Purpose:** Event-related route definitions
**Contains:**
- `GET /events` → getAllEvents controller

**What it does:** Maps HTTP requests to controller functions

#### `/event-booking-backend/src/routes/bookingRoutes.js`
**Purpose:** Booking-related route definitions
**Contains:**
- `POST /bookings` → createBooking controller
- `DELETE /bookings/:id` → deleteBooking controller

---

### Controllers (Business Logic)

#### `/event-booking-backend/src/controllers/eventController.js`
**Purpose:** Event retrieval logic
**Contains:**
- `getAllEvents()` function
  - Fetches all events from database
  - Orders by dateTime
  - Returns JSON response

**Simple logic:** Just reads and returns data

#### `/event-booking-backend/src/controllers/bookingController.js`
**Purpose:** Booking creation/cancellation with transaction logic
**Contains:**
- `createBooking()` function (lines 26-95)
  - **MOST CRITICAL FILE FOR CONCURRENCY**
  - Input validation
  - Prisma transaction for atomic booking
  - Seat availability check
  - Booking creation + seat decrement
  - Error handling

- `deleteBooking()` function (lines 95-150)
  - Prisma transaction for atomic cancellation
  - Booking deletion + seat restoration

**Why this file is important:**
- Contains the transaction logic that prevents overbooking
- Has extensive comments explaining concurrency safety
- Core business logic of the entire system

---

### Utilities

#### `/event-booking-backend/src/seed.js`
**Purpose:** Populate database with sample data
**Contains:**
- 5 sample events (conferences, festivals, workshops)
- Database seeding logic

**Run with:** `npm run seed`

---

## 📱 Frontend Files

### Configuration

#### `/event-booking-flutter/pubspec.yaml`
**Purpose:** Flutter project configuration
**Contains:**
- Dependencies (http, intl)
- Flutter SDK version
- Material Design configuration

#### `/event-booking-flutter/.gitignore`
**Purpose:** Git ignore rules for Flutter
**Contains:**
- Build artifacts
- IDE settings
- Generated files

#### `/event-booking-flutter/README.md`
**Purpose:** Frontend-specific documentation
**Contains:**
- Project structure
- Setup instructions
- Backend integration points
- UI customization guide

---

### Application Entry

#### `/event-booking-flutter/lib/main.dart`
**Purpose:** Flutter app entry point
**Contains:**
- `main()` function (app starts here)
- MaterialApp configuration
- Theme setup (Material 3, color scheme)
- Navigation to EmailInputScreen

**This is the first Flutter file that runs**

---

### Data Models

#### `/event-booking-flutter/lib/models/event.dart`
**Purpose:** Event data model
**Contains:**
- Event class definition
- `fromJson()` for parsing API responses
- `toJson()` for sending to API
- Helper properties (hasAvailableSeats, fillPercentage)

**Represents:** An event from the backend

#### `/event-booking-flutter/lib/models/booking.dart`
**Purpose:** Booking data model
**Contains:**
- Booking class definition
- `fromJson()` / `toJson()` methods

**Represents:** A user's booking

---

### Services (API Layer)

#### `/event-booking-flutter/lib/services/api_service.dart`
**Purpose:** HTTP client for backend communication
**Contains:**
- `getEvents()` - Fetches events from GET /events
- `createBooking()` - Posts to POST /bookings
- `cancelBooking()` - Calls DELETE /bookings/:id
- Error handling
- JSON parsing

**Important:** Update `baseUrl` here if backend is not on localhost

**Key integration points:**
- Line 9: baseUrl configuration
- Line 19: GET /events implementation
- Line 37: POST /bookings implementation
- Line 69: DELETE /bookings/:id implementation

---

### Screens (Full Pages)

#### `/event-booking-flutter/lib/screens/email_input_screen.dart`
**Purpose:** User identification screen
**Contains:**
- Email input form
- Validation logic
- Navigation to EventListScreen

**User flow:**
1. User opens app → sees this screen
2. User enters email
3. User taps "Continue"
4. Navigates to event list

**Why email-based:** Simple MVP approach, no OAuth needed

#### `/event-booking-flutter/lib/screens/event_list_screen.dart`
**Purpose:** Main event listing and booking screen
**Contains:**
- Event list display using ListView
- Loading state handling
- Error state handling
- Empty state handling
- Pull-to-refresh functionality
- Booking confirmation dialog
- Booking creation logic
- Success/error feedback

**Key functions:**
- `_loadEvents()` (line 43) - Fetches events from API
- `_showBookingDialog()` (line 57) - Shows confirmation dialog
- `_createBooking()` (line 100) - Creates booking via API
- `_buildBody()` (line 143) - Renders different UI states

**This is the main screen users interact with**

---

### Widgets (Reusable Components)

#### `/event-booking-flutter/lib/widgets/event_card.dart`
**Purpose:** Reusable event card component
**Contains:**
- Event display UI (title, date, time, capacity, seats)
- Color-coded seat availability
- "Book Now" button
- Date/time formatting

**Design principles:**
- Stateless widget (no internal state)
- Reusable across screens
- Material 3 design
- Clear visual hierarchy

**Color coding:**
- Green: Plenty of seats
- Orange: Limited seats (< 10)
- Red: Sold out

---

## 🗂️ File Organization Summary

### Backend Structure
```
event-booking-backend/
├── Configuration
│   ├── package.json          (Dependencies & scripts)
│   ├── .env.example          (Environment template)
│   └── .gitignore            (Git rules)
│
├── Database
│   └── prisma/schema.prisma  (Data models)
│
├── Application
│   ├── src/index.js          (Server entry point)
│   │
│   ├── src/routes/           (URL routing)
│   │   ├── eventRoutes.js
│   │   └── bookingRoutes.js
│   │
│   ├── src/controllers/      (Business logic)
│   │   ├── eventController.js
│   │   └── bookingController.js  ⭐ CRITICAL FOR CONCURRENCY
│   │
│   └── src/seed.js           (Sample data)
│
└── README.md                 (Backend docs)
```

### Frontend Structure
```
event-booking-flutter/
├── Configuration
│   ├── pubspec.yaml          (Dependencies)
│   ├── .gitignore            (Git rules)
│   └── README.md             (Frontend docs)
│
└── lib/
    ├── main.dart             (App entry point)
    │
    ├── models/               (Data models)
    │   ├── event.dart
    │   └── booking.dart
    │
    ├── services/             (API integration)
    │   └── api_service.dart  ⭐ BACKEND COMMUNICATION
    │
    ├── screens/              (Full-page views)
    │   ├── email_input_screen.dart
    │   └── event_list_screen.dart  ⭐ MAIN USER INTERFACE
    │
    └── widgets/              (Reusable components)
        └── event_card.dart
```

---

## 🎯 Files to Read First

### For Setup
1. `/README.md` - Overview
2. `/SETUP_GUIDE.md` - Step-by-step setup
3. `/event-booking-backend/.env.example` - Configure database
4. `/event-booking-flutter/lib/services/api_service.dart` - Update API URL

### For Understanding the System
1. `/MVP_DOCUMENTATION.md` - Complete technical docs
2. `/event-booking-backend/src/controllers/bookingController.js` - Transaction logic
3. `/event-booking-backend/prisma/schema.prisma` - Data models
4. `/event-booking-flutter/lib/screens/event_list_screen.dart` - Main UI

### For Extending the System
1. `/PROJECT_SUMMARY.md` - Architecture overview
2. Backend controllers - Business logic
3. Flutter screens - UI logic
4. Prisma schema - Database changes

---

## 🔍 Finding Specific Code

### "How does booking work?"
→ `/event-booking-backend/src/controllers/bookingController.js:26`

### "How do I change the theme color?"
→ `/event-booking-flutter/lib/main.dart:18`

### "Where is the API URL configured?"
→ `/event-booking-flutter/lib/services/api_service.dart:9`

### "What does the database look like?"
→ `/event-booking-backend/prisma/schema.prisma`

### "How does the UI render events?"
→ `/event-booking-flutter/lib/screens/event_list_screen.dart:143`

### "What's in the seed data?"
→ `/event-booking-backend/src/seed.js:9`

---

## 📊 File Importance Ranking

### ⭐⭐⭐ Critical (Must Understand)
1. `bookingController.js` - Core business logic
2. `schema.prisma` - Data structure
3. `event_list_screen.dart` - Main UI
4. `api_service.dart` - Backend communication

### ⭐⭐ Important (Should Review)
5. `index.js` - Server setup
6. `eventController.js` - Event retrieval
7. `main.dart` - App entry
8. `event_card.dart` - UI component

### ⭐ Supporting (Good to Know)
9. Route files - URL mapping
10. Model files - Data parsing
11. Seed file - Sample data
12. Email input screen - User identification

---

## 🚀 Quick Navigation

| I want to... | Go to... |
|--------------|----------|
| Understand concurrency | `bookingController.js:26` |
| Change database schema | `schema.prisma` |
| Modify event list UI | `event_list_screen.dart` |
| Add new API endpoint | `routes/` + `controllers/` |
| Change API URL | `api_service.dart:9` |
| Add new screen | `lib/screens/` + update `main.dart` |
| Customize theme | `main.dart:14` |
| Add sample data | `seed.js` |

---

This guide should help you navigate the codebase efficiently. For detailed explanations, refer to the specific documentation files mentioned at the top.
