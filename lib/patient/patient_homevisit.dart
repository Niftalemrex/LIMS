import 'package:flutter/material.dart';

class HomeVisitRequestScreen extends StatelessWidget {
  const HomeVisitRequestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Home Visit Request"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Request a Home Visit",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            const Text("Fill out the form below to request a sample collection at home."),
            const SizedBox(height: 20),

            TextField(
              decoration: const InputDecoration(
                labelText: "Full Name",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),

            TextField(
              decoration: const InputDecoration(
                labelText: "Address",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),

            TextField(
              decoration: const InputDecoration(
                labelText: "Preferred Date",
                border: OutlineInputBorder(),
              ),
              readOnly: true,
              onTap: () {
                // TODO: Add date picker here
              },
            ),
            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  // TODO: Handle form submission
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Home visit request submitted")),
                  );
                },
                icon: const Icon(Icons.send),
                label: const Text("Submit Request"),
              ),
            )
          ],
        ),
      ),
    );
  }
}
