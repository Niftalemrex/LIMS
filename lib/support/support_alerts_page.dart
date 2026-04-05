import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';

class SupportAlertsPage extends StatelessWidget {
  const SupportAlertsPage({Key? key}) : super(key: key);

  final List<Map<String, String>> alerts = const [
    {
      'id': 'ALRT-001',
      'title': 'Server downtime',
      'status': 'Critical',
      'date': '2025-08-01',
      'details': 'Main server is down since 2:00 AM.',
    },
    {
      'id': 'ALRT-002',
      'title': 'New user signup',
      'status': 'Info',
      'date': '2025-08-01',
      'details': 'A new user has signed up.',
    },
    {
      'id': 'ALRT-003',
      'title': 'Low disk space',
      'status': 'Warning',
      'date': '2025-07-31',
      'details': 'Disk space on backup server is low.',
    },
  ];

  Color _getStatusColor(String? status, ColorScheme colorScheme) {
    switch (status?.toLowerCase()) {
      case 'critical':
        return colorScheme.errorContainer;
      case 'warning':
        return colorScheme.secondaryContainer;
      case 'info':
        return colorScheme.primaryContainer;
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
        title: Text(t.systemAlerts),
        centerTitle: true,
        surfaceTintColor: colorScheme.surfaceTint,
        backgroundColor: colorScheme.surface,
        foregroundColor: colorScheme.onSurface,
        elevation: 1,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: isWide ? 32 : 16, vertical: 20),
        child: alerts.isEmpty
            ? Center(
          child: Text(
            t.noAlertsFound ?? 'No alerts found.',
            style: TextStyle(fontSize: 18, color: colorScheme.onSurfaceVariant),
          ),
        )
            : ListView.separated(
          itemCount: alerts.length,
          separatorBuilder: (_, __) => const SizedBox(height: 16),
          itemBuilder: (context, index) {
            final alert = alerts[index];
            final statusColor = _getStatusColor(alert['status'], colorScheme);

            return Material(
              color: colorScheme.surfaceVariant,
              borderRadius: BorderRadius.circular(12),
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                title: Text(
                  alert['title'] ?? '',
                  style: TextStyle(
                    fontSize: isWide ? 20 : 16,
                    fontWeight: FontWeight.bold,
                    color: colorScheme.onSurface,
                  ),
                ),
                subtitle: Text(
                  '${t.createdAt}: ${alert['date'] ?? ''}',
                  style: TextStyle(color: colorScheme.onSurfaceVariant),
                ),
                trailing: Chip(
                  label: Text(
                    alert['status'] ?? '',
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
                      title: Text('${t.systemAlerts} - ${alert['title']}'),
                      content: Text(alert['details'] ?? ''),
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
