import 'package:flutter/material.dart';

class PaymentsPage extends StatelessWidget {
  const PaymentsPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Sample payment records
    final List<Map<String, String>> payments = [
      {'id': 'PMT-001', 'amount': '\$100.00', 'status': 'Completed', 'date': '2025-07-15'},
      {'id': 'PMT-002', 'amount': '\$50.00', 'status': 'Pending', 'date': '2025-07-20'},
      {'id': 'PMT-003', 'amount': '\$75.00', 'status': 'Failed', 'date': '2025-07-25'},
    ];

    Color _getStatusColor(String status) {
      switch (status.toLowerCase()) {
        case 'completed':
          return Colors.green;
        case 'pending':
          return Colors.orange;
        case 'failed':
          return Colors.red;
        default:
          return Colors.grey;
      }
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Payments'),
        centerTitle: true,
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: payments.length,
        separatorBuilder: (_, __) => const Divider(),
        itemBuilder: (context, index) {
          final payment = payments[index];
          final statusColor = _getStatusColor(payment['status']!);

          return ListTile(
            leading: const Icon(Icons.payment),
            title: Text(payment['id']!),
            subtitle: Text('Amount: ${payment['amount']}\nDate: ${payment['date']}'),
            trailing: Text(
              payment['status']!,
              style: TextStyle(
                color: statusColor,
                fontWeight: FontWeight.bold,
              ),
            ),
            onTap: () {
              // Payment details or receipt
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Tapped payment ${payment['id']}')),
              );
            },
          );
        },
      ),
    );
  }
}
