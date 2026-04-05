import 'package:flutter/material.dart';
import '../shared/settings_body.dart';

class PatientSettingsScreen extends StatelessWidget {
  const PatientSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const SettingsBody(role: 'patient');
  }
}
