import 'package:flutter/material.dart';

class BranchesScreen extends StatelessWidget {
  const BranchesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final branches = [
      {"name": "Central Laboratory", "address": "123 Main Street, Addis Ababa", "phone": "+251 911 123 456"},
      {"name": "North Branch", "address": "45 Bole Road, Addis Ababa", "phone": "+251 922 345 678"},
      {"name": "West Branch", "address": "12 Olympia Avenue, Addis Ababa", "phone": "+251 933 456 789"},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Laboratory Branches"),
      ),
      body: ListView.separated(
        itemCount: branches.length,
        separatorBuilder: (_, __) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final branch = branches[index];
          return ListTile(
            leading: const Icon(Icons.location_on, color: Colors.blue),
            title: Text(branch["name"] ?? ""),
            subtitle: Text(branch["address"] ?? ""),
            trailing: IconButton(
              icon: const Icon(Icons.phone, color: Colors.green),
              onPressed: () {
                // TODO: Integrate phone dialer
              },
            ),
          );
        },
      ),
    );
  }
}
