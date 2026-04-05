import 'package:flutter/material.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  final List<Map<String, dynamic>> notifications = const [
    {
      'id': '1',
      'type': 'test_status',
      'title': 'Test Completed',
      'message': 'Your blood test is now complete and available for viewing.',
      'date': '2025-07-20 10:30 AM',
      'icon': Icons.check_circle,
      'color': Colors.green,
    },
    {
      'id': '2',
      'type': 'alert',
      'title': 'Appointment Reminder',
      'message': 'Your appointment is scheduled for tomorrow at 2:00 PM.',
      'date': '2025-07-21 08:00 AM',
      'icon': Icons.notifications_active,
      'color': Colors.orange,
    },
    {
      'id': '3',
      'type': 'test_status',
      'title': 'Test Pending',
      'message': 'Your urine test is still being processed.',
      'date': '2025-07-19 09:00 AM',
      'icon': Icons.hourglass_bottom,
      'color': Colors.blue,
    },
    {
      'id': '4',
      'type': 'alert',
      'title': 'System Maintenance',
      'message': 'The system will be down on Sunday 10 PM - 12 AM.',
      'date': '2025-07-18 06:00 PM',
      'icon': Icons.warning,
      'color': Colors.red,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: notifications.length,
        separatorBuilder: (_, __) => const Divider(height: 20),
        itemBuilder: (context, index) {
          final notif = notifications[index];
          return ListTile(
            leading: CircleAvatar(
              backgroundColor: notif['color'].withOpacity(0.1),
              child: Icon(notif['icon'], color: notif['color']),
            ),
            title: Text(
              notif['title'],
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text(notif['message']),
            trailing: Text(
              notif['date'],
              style: const TextStyle(fontSize: 12, color: Colors.grey),
            ),
            onTap: () {
              // Optionally show detailed view or mark as read
              showDialog(
                context: context,
                builder: (ctx) => AlertDialog(
                  title: Text(notif['title']),
                  content: Text(notif['message']),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(ctx),
                      child: const Text('Close'),
                    )
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
