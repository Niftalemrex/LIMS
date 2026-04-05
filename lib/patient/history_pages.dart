import 'package:flutter/material.dart';
import 'booking_screen.dart'; // reuse BookingCard widget

class HistoryPage extends StatelessWidget {
  final List<Map<String, String>> historyBookings;

  const HistoryPage({super.key, required this.historyBookings});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Booking History")),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: historyBookings.length,
        itemBuilder: (context, index) {
          final booking = historyBookings[index];
          return BookingCard(
            name: booking['name']!,
            date: booking['date']!,
            status: booking['status']!,
          );
        },
      ),
    );
  }
}
