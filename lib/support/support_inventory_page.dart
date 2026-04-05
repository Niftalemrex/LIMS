import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';

class SupportInventoryPage extends StatelessWidget {
  const SupportInventoryPage({Key? key}) : super(key: key);

  // Dummy inventory items (replace with real data or API)
  final List<Map<String, String>> inventoryItems = const [
    {'item': 'Laptop', 'quantity': '10', 'status': 'Available'},
    {'item': 'Headset', 'quantity': '5', 'status': 'Low Stock'},
    {'item': 'Mouse', 'quantity': '20', 'status': 'Available'},
  ];

  Color _getStatusColor(String status, ColorScheme colorScheme) {
    switch (status.toLowerCase()) {
      case 'available':
        return colorScheme.primaryContainer; // Greenish by default in Material3
      case 'low stock':
        return colorScheme.secondaryContainer.withOpacity(0.8); // Use secondaryContainer as orange-ish substitute
      case 'out of stock':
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
        title: Text(t.inventory),
        centerTitle: true,
        surfaceTintColor: colorScheme.surfaceTint,
        backgroundColor: colorScheme.surface,
        foregroundColor: colorScheme.onSurface,
        elevation: 1,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: isWide ? 32 : 16, vertical: 20),
        child: inventoryItems.isEmpty
            ? Center(
          child: Text(
            t.noInventoryItems,
            style: TextStyle(fontSize: 18, color: colorScheme.onSurfaceVariant),
          ),
        )
            : ListView.separated(
          itemCount: inventoryItems.length,
          separatorBuilder: (_, __) => const SizedBox(height: 16),
          itemBuilder: (context, index) {
            final item = inventoryItems[index];
            final statusColor = _getStatusColor(item['status']!, colorScheme);

            return Material(
              color: colorScheme.surfaceVariant,
              borderRadius: BorderRadius.circular(12),
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                title: Text(
                  item['item'] ?? '',
                  style: TextStyle(
                    fontSize: isWide ? 20 : 16,
                    fontWeight: FontWeight.bold,
                    color: colorScheme.onSurface,
                  ),
                ),
                subtitle: Text(
                  '${t.quantity}: ${item['quantity']}',
                  style: TextStyle(color: colorScheme.onSurfaceVariant),
                ),
                trailing: Chip(
                  label: Text(
                    item['status'] ?? '',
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
                      title: Text('${t.inventory} - ${item['item']}'),
                      content: Text('${t.status}: ${item['status']} \n${t.quantity}: ${item['quantity']}'),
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
