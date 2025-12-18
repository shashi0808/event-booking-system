import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/event.dart';
import '../models/booking.dart';

/// API Service for communicating with the backend
/// Handles all HTTP requests to the Node.js backend
class ApiService {
  // Update this with your backend URL
  static const String baseUrl = 'http://localhost:3000';

  /// Fetch all events from the backend
  ///
  /// BACKEND INTEGRATION: GET /events
  Future<List<Event>> getEvents() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/events'),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        final List<dynamic> jsonData = json.decode(response.body);
        return jsonData.map((json) => Event.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load events: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching events: $e');
    }
  }

  /// Create a new booking for an event
  ///
  /// BACKEND INTEGRATION: POST /bookings
  /// The backend will handle:
  /// - Checking seat availability
  /// - Creating the booking atomically
  /// - Decrementing available seats
  /// All within a database transaction
  Future<Booking> createBooking(String eventId, String userEmail) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/bookings'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({
          'eventId': eventId,
          'userEmail': userEmail,
        }),
      );

      if (response.statusCode == 201) {
        final jsonData = json.decode(response.body);
        return Booking.fromJson(jsonData['booking']);
      } else if (response.statusCode == 400) {
        final errorData = json.decode(response.body);
        throw Exception(errorData['error'] ?? 'Booking failed');
      } else if (response.statusCode == 404) {
        throw Exception('Event not found');
      } else {
        throw Exception('Failed to create booking: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error creating booking: $e');
    }
  }

  /// Get user's bookings
  ///
  /// BACKEND INTEGRATION: GET /bookings?email=userEmail
  Future<List<Map<String, dynamic>>> getUserBookings(String userEmail) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/bookings?email=$userEmail'),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        final List<dynamic> jsonData = json.decode(response.body);
        return jsonData.cast<Map<String, dynamic>>();
      } else {
        throw Exception('Failed to load bookings: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching bookings: $e');
    }
  }

  /// Cancel a booking
  ///
  /// BACKEND INTEGRATION: DELETE /bookings/:id
  /// The backend will:
  /// - Delete the booking
  /// - Increment available seats
  /// Both operations happen atomically in a transaction
  Future<void> cancelBooking(String bookingId) async {
    try {
      final response = await http.delete(
        Uri.parse('$baseUrl/bookings/$bookingId'),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        return;
      } else if (response.statusCode == 404) {
        throw Exception('Booking not found');
      } else {
        throw Exception('Failed to cancel booking: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error cancelling booking: $e');
    }
  }
}
