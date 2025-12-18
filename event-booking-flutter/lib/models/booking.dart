/// Booking model representing a user's booking for an event
class Booking {
  final String id;
  final String eventId;
  final String userEmail;
  final DateTime createdAt;

  Booking({
    required this.id,
    required this.eventId,
    required this.userEmail,
    required this.createdAt,
  });

  /// Creates a Booking from JSON response
  factory Booking.fromJson(Map<String, dynamic> json) {
    return Booking(
      id: json['id'],
      eventId: json['eventId'],
      userEmail: json['userEmail'],
      createdAt: DateTime.parse(json['createdAt']),
    );
  }

  /// Converts Booking to JSON for API requests
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'eventId': eventId,
      'userEmail': userEmail,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}
