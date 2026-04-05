import 'dart:convert';
import 'dart:io' show Platform;

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class NewAppointmentPage extends StatefulWidget {
  const NewAppointmentPage({super.key});

  @override
  State<NewAppointmentPage> createState() => _NewAppointmentPageState();
}

class _NewAppointmentPageState extends State<NewAppointmentPage> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _patientNameController = TextEditingController();
  final TextEditingController _withWhomController = TextEditingController();
  final TextEditingController _dateController = TextEditingController();
  final TextEditingController _timeController = TextEditingController();
  final TextEditingController _locationController = TextEditingController();
  final TextEditingController _notesController = TextEditingController();

  late final List<String> apiUrls;

  @override
  void initState() {
    super.initState();
    apiUrls = _getApiUrls();
  }

  List<String> _getApiUrls() {
    // Order matters: first reachable URL will be used
    if (kIsWeb) {
      return [
        "http://127.0.0.1:8000/api/patient-appointments/",
        "http://localhost:8000/api/patient-appointments/",
      ];
    }
    if (Platform.isAndroid) {
      return [
        "http://10.0.2.2:8000/api/patient-appointments/", // emulator
        "http://192.168.1.100:8000/api/patient-appointments/", // LAN
      ];
    }
    if (Platform.isIOS) {
      return [
        "http://127.0.0.1:8000/api/patient-appointments/",
        "http://192.168.1.100:8000/api/patient-appointments/",
      ];
    }
    // fallback for desktop
    return ["http://127.0.0.1:8000/api/patient-appointments/"];
  }

  @override
  void dispose() {
    _patientNameController.dispose();
    _withWhomController.dispose();
    _dateController.dispose();
    _timeController.dispose();
    _locationController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    final payload = {
      "patient_name": _patientNameController.text,
      "with_whom": _withWhomController.text,
      "date": _dateController.text,
      "time": _timeController.text,
      "location": _locationController.text,
      "notes": _notesController.text,
    };

    bool success = false;
    String lastError = "";

    // Try each API URL until one works
    for (final url in apiUrls) {
      try {
        final res = await http.post(
          Uri.parse(url),
          headers: {"Content-Type": "application/json"},
          body: jsonEncode(payload),
        );

        if (res.statusCode == 201) {
          success = true;
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Appointment saved successfully!")),
          );
          _clearForm();
          break;
        } else {
          lastError = "Failed: ${res.statusCode} ${res.body}";
        }
      } catch (e) {
        lastError = "Error: $e";
      }
    }

    if (!success) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(lastError)),
      );
    }
  }

  void _clearForm() {
    _patientNameController.clear();
    _withWhomController.clear();
    _dateController.clear();
    _timeController.clear();
    _locationController.clear();
    _notesController.clear();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
      initialDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() {
        _dateController.text = picked.toIso8601String().split("T").first;
      });
    }
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (picked != null) {
      setState(() {
        _timeController.text = picked.format(context);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("New Appointment")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Schedule a New Appointment",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),

              TextFormField(
                controller: _patientNameController,
                decoration: const InputDecoration(
                  labelText: "Patient Name",
                  border: OutlineInputBorder(),
                ),
                validator: (v) =>
                v == null || v.isEmpty ? "Please enter patient name" : null,
              ),
              const SizedBox(height: 16),

              TextFormField(
                controller: _withWhomController,
                decoration: const InputDecoration(
                  labelText: "With (Doctor/Lab/etc.)",
                  border: OutlineInputBorder(),
                ),
                validator: (v) =>
                v == null || v.isEmpty ? "Please enter with whom" : null,
              ),
              const SizedBox(height: 16),

              TextFormField(
                controller: _dateController,
                readOnly: true,
                onTap: _pickDate,
                decoration: const InputDecoration(
                  labelText: "Date",
                  border: OutlineInputBorder(),
                  suffixIcon: Icon(Icons.calendar_today),
                ),
                validator: (v) =>
                v == null || v.isEmpty ? "Please select a date" : null,
              ),
              const SizedBox(height: 16),

              TextFormField(
                controller: _timeController,
                readOnly: true,
                onTap: _pickTime,
                decoration: const InputDecoration(
                  labelText: "Time",
                  border: OutlineInputBorder(),
                  suffixIcon: Icon(Icons.access_time),
                ),
                validator: (v) =>
                v == null || v.isEmpty ? "Please select a time" : null,
              ),
              const SizedBox(height: 16),

              TextFormField(
                controller: _locationController,
                decoration: const InputDecoration(
                  labelText: "Location",
                  border: OutlineInputBorder(),
                ),
                validator: (v) =>
                v == null || v.isEmpty ? "Please enter location" : null,
              ),
              const SizedBox(height: 16),

              TextFormField(
                controller: _notesController,
                decoration: const InputDecoration(
                  labelText: "Notes",
                  border: OutlineInputBorder(),
                ),
                maxLines: 3,
              ),
              const SizedBox(height: 24),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _submit,
                  icon: const Icon(Icons.save),
                  label: const Text("Save Appointment"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
