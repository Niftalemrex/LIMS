import 'package:flutter/material.dart';

class AllBookingsPage extends StatelessWidget {
  final List<Map<String, String>> allBookings;

  const AllBookingsPage({super.key, required this.allBookings});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("All Bookings")),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: allBookings.length,
        itemBuilder: (context, index) {
          final booking = allBookings[index];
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

class BookingCard extends StatelessWidget {
  final String name;
  final String date;
  final String status;

  const BookingCard({
    super.key,
    required this.name,
    required this.date,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: const Icon(Icons.medical_services_outlined),
        title: Text(name, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text("Date: $date"),
        trailing: Chip(label: Text(status)),
      ),
    );
  }
}
