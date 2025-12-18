/// Event model representing an event that users can book
class Event {
  final String id;
  final String title;
  final DateTime dateTime;
  final int capacity;
  final int availableSeats;

  Event({
    required this.id,
    required this.title,
    required this.dateTime,
    required this.capacity,
    required this.availableSeats,
  });

  /// Creates an Event from JSON response
  factory Event.fromJson(Map<String, dynamic> json) {
    return Event(
      id: json['id'],
      title: json['title'],
      dateTime: DateTime.parse(json['dateTime']),
      capacity: json['capacity'],
      availableSeats: json['availableSeats'],
    );
  }

  /// Converts Event to JSON for API requests
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'dateTime': dateTime.toIso8601String(),
      'capacity': capacity,
      'availableSeats': availableSeats,
    };
  }

  /// Check if event has available seats
  bool get hasAvailableSeats => availableSeats > 0;

  /// Get percentage of seats filled
  double get fillPercentage {
    if (capacity == 0) return 0;
    return ((capacity - availableSeats) / capacity) * 100;
  }
}
