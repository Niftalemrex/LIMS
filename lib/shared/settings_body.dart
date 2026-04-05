import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../settings/settings_provider.dart';
import '../l10n/app_localizations.dart';

class SettingsBody extends StatelessWidget {
  final String role;
  const SettingsBody({super.key, this.role = 'patient'});

  static const List<Map<String, String>> languages = [
    {'code': 'en', 'name': 'English'},
    {'code': 'am', 'name': 'አማርኛ'},
    {'code': 'ti', 'name': 'ትግርኛ'},      // Tigrinya
    {'code': 'om', 'name': 'Afaan Oromoo'}, // Oromo
    {'code': 'ar', 'name': 'العربية'},     // Arabic
    {'code': 'zh', 'name': '中文'},        // Chinese (Simplified)
  ];

  @override
  Widget build(BuildContext context) {
    final settings = Provider.of<SettingsProvider>(context, listen: true);
    final loc = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(loc.settings),
        backgroundColor: Theme.of(context).colorScheme.primary,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(loc.appearance, style: Theme.of(context).textTheme.titleLarge),
          SwitchListTile(
            title: Text(loc.darkTheme),
            value: settings.isDarkMode,
            onChanged: (val) => settings.toggleTheme(val),
          ),
          const Divider(),
          Text(loc.language, style: Theme.of(context).textTheme.titleLarge),
          ListTile(
            title: Text(
              languages.firstWhere(
                    (lang) => lang['code'] == settings.languageCode,
                orElse: () => languages.first,
              )['name']!,
            ),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () => _showLanguageDialog(context, settings, loc),
          ),
        ],
      ),
    );
  }

  void _showLanguageDialog(
      BuildContext context,
      SettingsProvider settings,
      AppLocalizations loc,
      ) {
    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: Text(loc.selectLanguage),
          content: SizedBox(
            width: double.maxFinite,
            child: ListView(
              shrinkWrap: true,
              children: languages.map((lang) {
                return RadioListTile<String>(
                  title: Text(lang['name']!),
                  value: lang['code']!,
                  groupValue: settings.languageCode,
                  onChanged: (value) {
                    if (value != null) {
                      settings.setLanguage(value);
                      Navigator.pop(context);
                    }
                  },
                );
              }).toList(),
            ),
          ),
        );
      },
    );
  }
}