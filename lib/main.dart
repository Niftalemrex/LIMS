import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'l10n/app_localizations.dart';
import 'settings/settings_provider.dart';

// Shared Screens
import 'screens/splash_screen.dart';
import 'screens/login_screen.dart';
import 'screens/signup_screen.dart';

// Patient Screens
import 'patient/patient_dashboard.dart';
import 'patient/new_appointment_page.dart'; // ✅ Correct one
import 'support/support_chat_page.dart';
import 'patient/payments_page.dart';
import 'patient/history_pages.dart';
import 'patient/reports_screen.dart';
import 'patient/profile_screen.dart' as patient;
import 'patient/packages_screen.dart';
import 'patient/notifications_screen.dart';
import 'patient/support_screen.dart';
import 'patient/settings_screen.dart';
import 'patient/patient_homevisit.dart';
import 'patient/patient_branches.dart';

// Support Screens
import 'support/support_dashboard.dart';
import 'support/profile_screen.dart' as support;
import 'support/support_tickets_page.dart';
import 'support/support_settings_screen.dart';
import 'support/support_inventory_page.dart';
import 'support/support_alerts_page.dart';
import 'support/support_reorders_page.dart';
import 'support/team_management_page.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => SettingsProvider(),
      child: const RootApp(),
    ),
  );
}

class RootApp extends StatelessWidget {
  const RootApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<SettingsProvider>(
      builder: (context, settings, _) {
        return MaterialApp(
          title: 'Phoenixopia LIMS',
          debugShowCheckedModeBanner: false,
          themeMode: settings.currentThemeMode,
          theme: ThemeData.light().copyWith(
            useMaterial3: true,
            colorScheme: ColorScheme.fromSeed(
              seedColor: Colors.blue,
              brightness: Brightness.light,
            ),
          ),
          darkTheme: ThemeData.dark().copyWith(
            useMaterial3: true,
            colorScheme: ColorScheme.fromSeed(
              seedColor: Colors.blue,
              brightness: Brightness.dark,
            ),
          ),
          locale: settings.currentLocale,
          supportedLocales: const [
            Locale('en'),
            Locale('am'),
            Locale('ti'),
            Locale('om'),
            Locale('ar'),
            Locale('zh'),
          ],
          localizationsDelegates: [
            AppLocalizations.delegate,
            ...GlobalMaterialLocalizations.delegates,
            GlobalWidgetsLocalizations.delegate,
            _FallbackMaterialLocalizationsDelegate(),
            _FallbackCupertinoLocalizationsDelegate(),
          ],
          builder: (context, child) {
            final locale = Localizations.localeOf(context);
            final textDirection =
            locale.languageCode == 'ar' ? TextDirection.rtl : TextDirection.ltr;

            return Directionality(
              textDirection: textDirection,
              child: MediaQuery(
                data: MediaQuery.of(context).copyWith(
                  textScaleFactor: 1.0,
                ),
                child: child!,
              ),
            );
          },
          initialRoute: '/',
          routes: {
            '/': (context) => const SplashScreen(),
            '/auth/login': (context) => const LoginScreen(),
            '/auth/signup': (context) => const SignupScreen(),

            // Patient Routes
            '/patient/dashboard': (context) => const PatientDashboard(),
            '/patient/settings': (context) => const PatientSettingsScreen(),
           // '/patient/bookings': (context) => AllBookingsPage(allBookings: []),
            '/patient/newappointment': (context) => const NewAppointmentPage(), // ✅ fixed
            '/patient/reports': (context) => const ReportsScreen(),
            '/patient/profile': (context) => const patient.ProfileScreen(),
            '/patient/packages': (context) => const PackagesScreen(),
            '/patient/notifications': (context) => const NotificationsScreen(),
            '/patient/support': (context) => const SupportScreen(),
            '/patient/payments': (context) => const PaymentsPage(),
            '/patient/history': (context) => HistoryPage(historyBookings: []),
            '/patient/homevisit': (context) => const HomeVisitRequestScreen(),
            '/patient/branches': (context) => const BranchesScreen(),

            // Support Routes
            '/support/dashboard': (context) => const SupportDashboard(),
            '/support/tickets': (context) => const SupportTicketsPage(),
            '/support/chat': (context) => const SupportChatPage(),
            '/support/profile': (context) => const support.ProfileScreen(),
            '/support/settings': (context) => const SupportSettingsScreen(),
            '/support/inventory': (context) => const SupportInventoryPage(),
            '/support/alerts': (context) => const SupportAlertsPage(),
            '/support/reorders': (context) => const SupportReordersPage(),
            '/support/team-management': (context) => const TeamManagementPage(),
          },
        );
      },
    );
  }
}

// Fallback delegates
class _FallbackMaterialLocalizationsDelegate
    extends LocalizationsDelegate<MaterialLocalizations> {
  const _FallbackMaterialLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => true;

  @override
  Future<MaterialLocalizations> load(Locale locale) async =>
      DefaultMaterialLocalizations();

  @override
  bool shouldReload(_FallbackMaterialLocalizationsDelegate old) => false;
}

class _FallbackCupertinoLocalizationsDelegate
    extends LocalizationsDelegate<CupertinoLocalizations> {
  const _FallbackCupertinoLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => true;

  @override
  Future<CupertinoLocalizations> load(Locale locale) async =>
      DefaultCupertinoLocalizations();

  @override
  bool shouldReload(_FallbackCupertinoLocalizationsDelegate old) => false;
}
