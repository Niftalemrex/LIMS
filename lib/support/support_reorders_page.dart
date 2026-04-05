import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';

class SupportReordersPage extends StatelessWidget {
  const SupportReordersPage({Key? key}) : super(key: key);

  final List<Map<String, String>> reorders = const [
    {
      'id': 'REORD-001',
      'item': 'Test Kits',
      'status': 'Pending',
      'date': '2025-08-01',
      'details': 'Need to reorder 100 test kits.',
    },
    {
      'id': 'REORD-002',
      'item': 'Syringes',
      'status': 'Completed',
      'date': '2025-07-28',
      'details': 'Reorder completed for 500 syringes.',
    },
    {
      'id': 'REORD-003',
      'item': 'Gloves',
      'status': 'Cancelled',
      'date': '2025-07-25',
      'details': 'Order cancelled due to supplier issues.',
    },
  ];

  Color _getStatusColor(String? status, ColorScheme colorScheme) {
    switch (status?.toLowerCase()) {
      case 'pending':
        return colorScheme.secondaryContainer; // Orange-like tone
      case 'completed':
        return colorScheme.primaryContainer;   // Green-ish tone by default
      case 'cancelled':
        return colorScheme.errorContainer;
      default:
        return colorScheme.surfaceVariant;
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final isWide = MediaQuery.of(context).size.width > 600;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(t.reorders),
        centerTitle: true,
        surfaceTintColor: colorScheme.surfaceTint,
        backgroundColor: colorScheme.surface,
        foregroundColor: colorScheme.onSurface,
        elevation: 1,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: isWide ? 32 : 16, vertical: 20),
        child: reorders.isEmpty
            ? Center(
          child: Text(
            t.noReordersFound ?? 'No reorders found.',
            style: TextStyle(fontSize: 18, color: colorScheme.onSurfaceVariant),
          ),
        )
            : ListView.separated(
          itemCount: reorders.length,
          separatorBuilder: (_, __) => const SizedBox(height: 16),
          itemBuilder: (context, index) {
            final reorder = reorders[index];
            final statusColor = _getStatusColor(reorder['status'], colorScheme);

            return Material(
              color: colorScheme.surfaceVariant,
              borderRadius: BorderRadius.circular(12),
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                title: Text(
                  reorder['item'] ?? '',
                  style: TextStyle(
                    fontSize: isWide ? 20 : 16,
                    fontWeight: FontWeight.bold,
                    color: colorScheme.onSurface,
                  ),
                ),
                subtitle: Text(
                  '${t.createdAt}: ${reorder['date'] ?? ''}',
                  style: TextStyle(color: colorScheme.onSurfaceVariant),
                ),
                trailing: Chip(
                  label: Text(
                    reorder['status'] ?? '',
                    style: TextStyle(
                      color: statusColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  backgroundColor: statusColor.withOpacity(0.15),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (_) => AlertDialog(
                      title: Text('${t.reorders} - ${reorder['item']}'),
                      content: Text(reorder['details'] ?? ''),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: Text(t.close),
                        ),
                      ],
                      backgroundColor: colorScheme.surface,
                      titleTextStyle: TextStyle(
                        color: colorScheme.onSurface,
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                      contentTextStyle: TextStyle(
                        color: colorScheme.onSurfaceVariant,
                        fontSize: 16,
                      ),
                    ),
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
