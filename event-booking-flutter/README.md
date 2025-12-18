# Event Booking Flutter App - MVP

A simple event booking mobile app built with Flutter and Material 3.

## Project Structure

```
lib/
├── main.dart                      # App entry point
├── models/
│   ├── event.dart                 # Event data model
│   └── booking.dart               # Booking data model
├── services/
│   └── api_service.dart           # HTTP client for backend API
├── screens/
│   ├── email_input_screen.dart    # User identification screen
│   └── event_list_screen.dart     # Main event listing screen
└── widgets/
    └── event_card.dart            # Reusable event card component
```

## Features

1. **Email-Based Identification**
   - Simple email input for user identification
   - No third-party authentication required

2. **Event Listing**
   - Card-based layout showing all events
   - Real-time seat availability
   - Visual indicators for seat status

3. **Event Booking**
   - Confirmation dialog before booking
   - Loading states during API calls
   - Success/error feedback
   - Automatic list refresh after booking

## Setup Instructions

### Prerequisites
- Flutter SDK (3.0.0 or higher)
- Backend API running on `http://localhost:3000`

### Installation

1. Install dependencies:
```bash
flutter pub get
```

2. Update API URL (if needed):
   - Open `lib/services/api_service.dart`
   - Update the `baseUrl` constant with your backend URL

3. Run the app:
```bash
flutter run
```

## Backend Integration Points

The app communicates with the backend through three main API endpoints:

### GET /events
- **Usage:** `lib/screens/event_list_screen.dart:43`
- Fetches all available events
- Called on screen load and after each booking

### POST /bookings
- **Usage:** `lib/screens/event_list_screen.dart:100`
- Creates a new booking
- Backend handles seat availability check and atomic updates

### DELETE /bookings/:id
- Not yet implemented in UI
- Can be added in "My Bookings" screen

## UI/UX Design Principles

- **Material 3 Design:** Modern, clean interface
- **Clear States:** Loading, error, empty, and success states
- **User Feedback:** Snackbars for success/error messages
- **Pull to Refresh:** Swipe down to reload events
- **Disabled States:** "Book Now" button disabled when sold out
- **Color Coding:**
  - Green: Plenty of seats available
  - Orange: Limited seats (< 10)
  - Red: Sold out

## Customization

### Change Theme Color
Edit `lib/main.dart:18`:
```dart
colorScheme: ColorScheme.fromSeed(
  seedColor: Colors.blue, // Change this color
),
```

### Change Backend URL
Edit `lib/services/api_service.dart:9`:
```dart
static const String baseUrl = 'http://your-backend-url:3000';
```

## Running on Different Platforms

### Android
```bash
flutter run -d android
```

### iOS
```bash
flutter run -d ios
```

### Web (for testing)
```bash
flutter run -d chrome
```

Note: For Android/iOS physical devices, update the API URL to use your computer's local IP address instead of `localhost`.
