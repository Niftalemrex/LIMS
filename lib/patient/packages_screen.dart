import 'package:flutter/material.dart';

class PackagesScreen extends StatelessWidget {
  const PackagesScreen({super.key});

  final List<Map<String, dynamic>> packages = const [
    {
      'id': 'basic',
      'title': 'Basic Health Checkup',
      'description': 'Includes blood pressure, BMI, and basic blood tests.',
      'price': 29.99,
      'duration': '1 Day',
    },
    {
      'id': 'advanced',
      'title': 'Advanced Health Screening',
      'description': 'Complete blood panel and cardiovascular risk assessment.',
      'price': 79.99,
      'duration': '2 Days',
    },
    {
      'id': 'premium',
      'title': 'Premium Wellness Package',
      'description': 'Includes advanced screening + nutrition consultation.',
      'price': 129.99,
      'duration': '3 Days',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Health Packages'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: packages.length,
        itemBuilder: (context, index) {
          final pkg = packages[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 16),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            elevation: 3,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    pkg['title'],
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(pkg['description'], style: const TextStyle(fontSize: 14)),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '\$${pkg['price'].toStringAsFixed(2)}',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                      ),
                      Text(
                        pkg['duration'],
                        style: const TextStyle(fontSize: 14, fontStyle: FontStyle.italic),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          // Simulate buying action
                          showDialog(
                            context: context,
                            builder: (ctx) => AlertDialog(
                              title: Text('Buy Package'),
                              content: Text('Do you want to buy "${pkg['title']}"?'),
                              actions: [
                                TextButton(
                                  onPressed: () => Navigator.pop(ctx),
                                  child: const Text('Cancel'),
                                ),
                                ElevatedButton(
                                  onPressed: () {
                                    Navigator.pop(ctx);
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text('Purchased "${pkg['title']}" (simulated).'),
                                      ),
                                    );
                                  },
                                  child: const Text('Buy'),
                                ),
                              ],
                            ),
                          );
                        },
                        child: const Text('Buy'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
