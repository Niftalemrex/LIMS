import 'package:flutter/material.dart';
import '../shared/settings_body.dart';

class SupportSettingsScreen extends StatelessWidget {
  const SupportSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const SettingsBody(role: 'support');
  }
}
