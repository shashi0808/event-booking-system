import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/event.dart';

/// Reusable Event Card Widget
/// Displays event information in a clean, card-based layout
class EventCard extends StatelessWidget {
  final Event event;
  final VoidCallback onBookNow;

  const EventCard({
    super.key,
    required this.event,
    required this.onBookNow,
  });

  @override
  Widget build(BuildContext context) {
    final dateFormat = DateFormat('MMM dd, yyyy');
    final timeFormat = DateFormat('hh:mm a');
    final theme = Theme.of(context);

    // Determine seat availability color
    Color getSeatColor() {
      if (event.availableSeats == 0) return Colors.red;
      if (event.availableSeats < 10) return Colors.orange;
      return Colors.green;
    }

    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Event Title
            Text(
              event.title,
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),

            // Date and Time
            Row(
              children: [
                Icon(Icons.calendar_today, size: 16, color: Colors.grey[600]),
                const SizedBox(width: 8),
                Text(
                  dateFormat.format(event.dateTime),
                  style: theme.textTheme.bodyMedium,
                ),
                const SizedBox(width: 16),
                Icon(Icons.access_time, size: 16, color: Colors.grey[600]),
                const SizedBox(width: 8),
                Text(
                  timeFormat.format(event.dateTime),
                  style: theme.textTheme.bodyMedium,
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Capacity Information
            Row(
              children: [
                Icon(Icons.people, size: 16, color: Colors.grey[600]),
                const SizedBox(width: 8),
                Text(
                  'Capacity: ${event.capacity}',
                  style: theme.textTheme.bodyMedium,
                ),
              ],
            ),
            const SizedBox(height: 8),

            // Available Seats
            Row(
              children: [
                Icon(Icons.event_seat, size: 16, color: getSeatColor()),
                const SizedBox(width: 8),
                Text(
                  'Available: ${event.availableSeats}',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: getSeatColor(),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Book Now Button
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: event.hasAvailableSeats ? onBookNow : null,
                icon: const Icon(Icons.book_online),
                label: Text(
                  event.hasAvailableSeats ? 'Book Now' : 'Sold Out',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
