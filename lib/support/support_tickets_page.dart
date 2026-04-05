import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';

class SupportTicketsPage extends StatelessWidget {
  const SupportTicketsPage({Key? key}) : super(key: key);

  // Dummy ticket data
  final List<Map<String, String>> tickets = const [
    {
      'id': 'TCK-001',
      'subject': 'Unable to login',
      'status': 'Open',
      'created': '2025-08-01',
      'details': 'I cannot log in with my credentials.',
    },
    {
      'id': 'TCK-002',
      'subject': 'App crashes on startup',
      'status': 'In Progress',
      'created': '2025-07-30',
      'details': 'App crashes immediately after launch on Android.',
    },
    {
      'id': 'TCK-003',
      'subject': 'Payment not processed',
      'status': 'Resolved',
      'created': '2025-07-28',
      'details': 'My payment failed but money was deducted.',
    },
  ];

  Color _getStatusColor(String? status) {
    switch (status?.toLowerCase()) {
      case 'open':
        return Colors.redAccent;
      case 'in progress':
        return Colors.orangeAccent;
      case 'resolved':
        return Colors.green;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(t.supportTickets),
        centerTitle: true,
        backgroundColor: Colors.blueGrey.shade900,
        elevation: 4,
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth > 600;

          return Padding(
            padding: EdgeInsets.symmetric(
              horizontal: isWide ? 32 : 16,
              vertical: isWide ? 24 : 12,
            ),
            child: ListView.builder(
              itemCount: tickets.length,
              itemBuilder: (context, index) {
                final ticket = tickets[index];
                final statusColor = _getStatusColor(ticket['status']);

                return Card(
                  elevation: 3,
                  margin: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  shadowColor: Colors.black54,
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(20),
                    title: Text(
                      ticket['subject'] ?? t.noDetails,
                      style: TextStyle(
                        fontSize: isWide ? 22 : 18,
                        fontWeight: FontWeight.w700,
                        color: Colors.blueGrey.shade900,
                      ),
                    ),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Text(
                        '${t.createdAt}: ${ticket['created'] ?? t.noDetails}',
                        style: TextStyle(
                          fontSize: isWide ? 16 : 14,
                          color: Colors.grey.shade700,
                        ),
                      ),
                    ),
                    trailing: Chip(
                      label: Text(
                        ticket['status'] ?? t.noDetails,
                        style: TextStyle(
                          color: statusColor,
                          fontWeight: FontWeight.bold,
                          fontSize: isWide ? 16 : 14,
                        ),
                      ),
                      backgroundColor: statusColor.withOpacity(0.2),
                      padding: EdgeInsets.symmetric(
                        horizontal: isWide ? 16 : 10,
                        vertical: isWide ? 10 : 6,
                      ),
                    ),
                    onTap: () {
                      showDialog(
                        context: context,
                        builder: (_) => AlertDialog(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          title: Text('${t.ticketDetails} (${ticket['id']})'),
                          content: Text(ticket['details'] ?? t.noDetails),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: Text(t.close),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
