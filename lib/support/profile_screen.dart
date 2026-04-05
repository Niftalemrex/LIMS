import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  _ProfileScreenState createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _formKey = GlobalKey<FormState>();

  String _name = "John Doe";
  String _email = "john.doe@example.com";
  String _phone = "+1 234 567 8901";

  bool _isEditing = false;

  void _toggleEdit() {
    setState(() {
      _isEditing = !_isEditing;
    });
  }

  void _saveProfile() {
    if (_formKey.currentState?.validate() ?? false) {
      _formKey.currentState?.save();
      setState(() {
        _isEditing = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context)!.profileSaved ?? 'Profile saved'),
          backgroundColor: Theme.of(context).colorScheme.primaryContainer,
          behavior: SnackBarBehavior.floating,
        ),
      );
      // TODO: Save data to backend or local storage
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(t.profile),
        backgroundColor: colorScheme.surface,
        foregroundColor: colorScheme.onSurface,
        elevation: 1,
        actions: [
          if (!_isEditing)
            IconButton(
              icon: const Icon(Icons.edit),
              onPressed: _toggleEdit,
              tooltip: t.editProfile,
              color: colorScheme.primary,
            ),
          if (_isEditing)
            IconButton(
              icon: const Icon(Icons.save),
              onPressed: _saveProfile,
              tooltip: t.saveProfile,
              color: colorScheme.primary,
            ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              _buildTextField(
                label: t.name,
                initialValue: _name,
                enabled: _isEditing,
                validator: (value) =>
                (value == null || value.isEmpty) ? t.enterYourName : null,
                onSaved: (value) => _name = value ?? '',
                colorScheme: colorScheme,
              ),
              const SizedBox(height: 16),
              _buildTextField(
                label: t.email,
                initialValue: _email,
                enabled: _isEditing,
                keyboardType: TextInputType.emailAddress,
                validator: (value) {
                  if (value == null || value.isEmpty) return t.enterYourEmail;
                  final emailRegex = RegExp(
                      r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+/=?^_`{|}~-]+@[a-zA-Z0-9]+\.[a-zA-Z]+");
                  if (!emailRegex.hasMatch(value)) return t.enterValidEmail;
                  return null;
                },
                onSaved: (value) => _email = value ?? '',
                colorScheme: colorScheme,
              ),
              const SizedBox(height: 16),
              _buildTextField(
                label: t.phone,
                initialValue: _phone,
                enabled: _isEditing,
                keyboardType: TextInputType.phone,
                validator: (value) =>
                (value == null || value.isEmpty) ? t.enterYourPhone : null,
                onSaved: (value) => _phone = value ?? '',
                colorScheme: colorScheme,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required String label,
    required String initialValue,
    required bool enabled,
    TextInputType keyboardType = TextInputType.text,
    String? Function(String?)? validator,
    void Function(String?)? onSaved,
    required ColorScheme colorScheme,
  }) {
    return TextFormField(
      initialValue: initialValue,
      enabled: enabled,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        border: enabled
            ? OutlineInputBorder(borderRadius: BorderRadius.circular(12))
            : InputBorder.none,
        filled: !enabled,
        fillColor: enabled ? null : colorScheme.surfaceVariant,
        focusedBorder: enabled
            ? OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: colorScheme.primary, width: 2),
        )
            : null,
      ),
      validator: validator,
      onSaved: onSaved,
      style: TextStyle(color: colorScheme.onSurface),
    );
  }
}
