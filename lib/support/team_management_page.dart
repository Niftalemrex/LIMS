import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';

class TeamManagementPage extends StatefulWidget {
  const TeamManagementPage({super.key});

  @override
  State<TeamManagementPage> createState() => _TeamManagementPageState();
}

class _TeamManagementPageState extends State<TeamManagementPage> {
  final List<Map<String, String>> _teamMembers = [
    {'name': 'Alice Johnson', 'role': 'Support Lead', 'email': 'alice@example.com'},
    {'name': 'Bob Smith', 'role': 'Support Agent', 'email': 'bob@example.com'},
    {'name': 'Carol Davis', 'role': 'Support Agent', 'email': 'carol@example.com'},
    {'name': 'David Lee', 'role': 'Support Manager', 'email': 'david@example.com'},
  ];

  String _searchTerm = '';

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final filteredMembers = _teamMembers
        .where((member) =>
    member['name']!.toLowerCase().contains(_searchTerm.toLowerCase()) ||
        member['role']!.toLowerCase().contains(_searchTerm.toLowerCase()) ||
        member['email']!.toLowerCase().contains(_searchTerm.toLowerCase()))
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(t.teamManagement),
        centerTitle: true,
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth > 600;

          return Padding(
            padding: EdgeInsets.symmetric(horizontal: isWide ? 48 : 16, vertical: 24),
            child: Column(
              children: [
                TextField(
                  decoration: InputDecoration(
                    labelText: t.search,
                    prefixIcon: const Icon(Icons.search),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  onChanged: (value) => setState(() => _searchTerm = value),
                ),
                const SizedBox(height: 20),
                Expanded(
                  child: filteredMembers.isEmpty
                      ? Center(
                    child: Text(
                      t.noResultsFound,
                      style: TextStyle(fontSize: isWide ? 20 : 16, color: Colors.grey),
                    ),
                  )
                      : GridView.builder(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: isWide ? 3 : 1,
                      crossAxisSpacing: 20,
                      mainAxisSpacing: 20,
                      childAspectRatio: 3,
                    ),
                    itemCount: filteredMembers.length,
                    itemBuilder: (context, index) {
                      final member = filteredMembers[index];
                      return Card(
                        elevation: 3,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                          child: Row(
                            children: [
                              CircleAvatar(
                                radius: 28,
                                child: Text(
                                  member['name']![0],
                                  style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      member['name'] ?? '',
                                      style: TextStyle(
                                        fontSize: isWide ? 18 : 16,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Text(
                                      member['role'] ?? '',
                                      style: TextStyle(color: Colors.grey[700]),
                                    ),
                                    Text(
                                      member['email'] ?? '',
                                      style: TextStyle(color: Colors.grey[600], fontSize: 12),
                                    ),
                                  ],
                                ),
                              ),
                              IconButton(
                                icon: const Icon(Icons.edit, color: Colors.blueAccent),
                                onPressed: () {
                                  // TODO: Implement edit functionality
                                },
                                tooltip: t.edit,
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
