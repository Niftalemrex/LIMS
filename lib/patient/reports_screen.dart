import 'package:flutter/material.dart';

class ReportsScreen extends StatefulWidget {
  const ReportsScreen({super.key});

  @override
  State<ReportsScreen> createState() => _ReportsScreenState();
}

class _ReportsScreenState extends State<ReportsScreen> {
  String? selectedReportId;

  final List<Map<String, String>> reports = [
    {
      "id": "1",
      "title": "Blood Test",
      "date": "July 21, 2025",
      "summary": "Normal blood levels. No anomalies found."
    },
    {
      "id": "2",
      "title": "X-Ray Chest",
      "date": "July 10, 2025",
      "summary": "Mild congestion noted in upper lungs."
    },
  ];

  Map<String, String>? get selectedReport {
    return reports.firstWhere((r) => r['id'] == selectedReportId, orElse: () => {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(selectedReportId == null ? 'Test Reports' : selectedReport?['title'] ?? 'Report'),
        leading: selectedReportId != null
            ? IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            setState(() {
              selectedReportId = null;
            });
          },
        )
            : null,
      ),
      body: selectedReportId == null ? _buildReportList() : _buildReportDetail(),
    );
  }

  Widget _buildReportList() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: reports.length,
      itemBuilder: (context, index) {
        final report = reports[index];
        return Card(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          elevation: 2,
          margin: const EdgeInsets.only(bottom: 12),
          child: ListTile(
            title: Text(report['title']!, style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text("Date: ${report['date']}"),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () {
              setState(() {
                selectedReportId = report['id'];
              });
            },
          ),
        );
      },
    );
  }

  Widget _buildReportDetail() {
    final report = selectedReport!;
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Report ID: ${report['id']}", style: const TextStyle(fontSize: 14, color: Colors.grey)),
          const SizedBox(height: 8),
          Text("Date: ${report['date']}", style: const TextStyle(fontSize: 16)),
          const SizedBox(height: 16),
          Container(
            height: 200,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Center(
              child: Icon(Icons.picture_as_pdf, size: 64, color: Colors.red),
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            "AI-Generated Summary",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          Text(report['summary']!, style: const TextStyle(fontSize: 16)),
        ],
      ),
    );
  }
}
