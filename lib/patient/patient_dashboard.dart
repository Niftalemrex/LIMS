import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';

class PatientDashboard extends StatefulWidget {
  const PatientDashboard({super.key});

  @override
  State<PatientDashboard> createState() => _PatientDashboardState();
}

class _PatientDashboardState extends State<PatientDashboard> {
  bool isSidebarCollapsed = false;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return LayoutBuilder(
      builder: (context, constraints) {
        final bool isLargeScreen = constraints.maxWidth >= 600;

        return Scaffold(
          key: _scaffoldKey,
          drawer: isLargeScreen
              ? null
              : SizedBox(
            width: 180,
            child: Drawer(
              child: _buildSidebarContent(context, isCollapsed: false, isDrawer: true),
            ),
          ),
          body: Row(
            children: [
              if (isLargeScreen)
                AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  width: isSidebarCollapsed ? 70 : 220,
                  color: Theme.of(context).colorScheme.surface,
                  child: _buildSidebarContent(context, isCollapsed: isSidebarCollapsed),
                ),
              Expanded(
                child: Column(
                  children: [
                    _buildHeader(context, isLargeScreen, loc),
                    Expanded(child: _buildDashboardContent(context, loc)),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSidebarContent(BuildContext context,
      {required bool isCollapsed, bool isDrawer = false}) {
    final loc = AppLocalizations.of(context)!;

    return Column(
      children: [
        const SizedBox(height: 24),
        if (!isDrawer)
          Align(
            alignment: Alignment.topRight,
            child: IconButton(
              icon: Icon(
                isCollapsed ? Icons.menu : Icons.menu_open,
              ),
              onPressed: () {
                setState(() {
                  isSidebarCollapsed = !isSidebarCollapsed;
                });
              },
            ),
          ),
        const SizedBox(height: 16),

        // Dashboard
        _buildSidebarItem(context, Icons.dashboard, loc.dashboard, '/patient/dashboard',
            isCollapsed: isCollapsed, isDrawer: isDrawer),

        // Book Test
        _buildSidebarItem(context, Icons.medical_services, loc.bookTest ?? "Book Test", '/patient/bookings',
            isCollapsed: isCollapsed, isDrawer: isDrawer),

        // New Booking
        _buildSidebarItem(
          context,
          Icons.add_box,
          loc.newBooking ?? "New Booking",
          '/patient/newappointment', // ✅ fixed spelling
          isCollapsed: isCollapsed,
          isDrawer: isDrawer,
        ),


        // History
        _buildSidebarItem(context, Icons.history, loc.history ?? "History", '/patient/history',
            isCollapsed: isCollapsed, isDrawer: isDrawer),

        // Reports
        _buildSidebarItem(context, Icons.file_copy, loc.reports ?? "Reports", '/patient/reports',
            isCollapsed: isCollapsed, isDrawer: isDrawer),

        // Profile
        _buildSidebarItem(context, Icons.person, loc.profile ?? "Profile", '/patient/profile',
            isCollapsed: isCollapsed, isDrawer: isDrawer),

        // Payments
        _buildSidebarItem(context, Icons.wallet, loc.payments ?? "Payments", '/patient/payments',
            isCollapsed: isCollapsed, isDrawer: isDrawer),

        // Packages
        _buildSidebarItem(context, Icons.local_offer, loc.packages ?? "Packages", '/patient/packages',
            isCollapsed: isCollapsed, isDrawer: isDrawer),

        // Home Visit Request
        _buildSidebarItem(context, Icons.home, loc.homeVisit ?? "Home Visit Request", '/patient/homevisit',
            isCollapsed: isCollapsed, isDrawer: isDrawer),

        // Laboratory Branches
        _buildSidebarItem(context, Icons.location_on, loc.branches ?? "Branches", '/patient/branches',
            isCollapsed: isCollapsed, isDrawer: isDrawer),

        // Support
        _buildSidebarItem(context, Icons.support_agent, loc.support ?? "Support", '/patient/support',
            isCollapsed: isCollapsed, isDrawer: isDrawer),

        // Settings
        _buildSidebarItem(context, Icons.settings, loc.settings, '/patient/settings',
            isCollapsed: isCollapsed, isDrawer: isDrawer),

        const Spacer(),

        // Logout
        _buildSidebarItem(context, Icons.logout, loc.logout ?? "Logout", '/auth/login',
            replace: true, isCollapsed: isCollapsed, isDrawer: isDrawer),

        const SizedBox(height: 16),
      ],
    );
  }


  Widget _buildSidebarItem(BuildContext context, IconData icon, String label, String route,
      {bool replace = false, required bool isCollapsed, bool isDrawer = false}) {
    final colorScheme = Theme.of(context).colorScheme;

    return ListTile(
      leading: Icon(icon, color: colorScheme.primary),
      title: isCollapsed
          ? null
          : Text(label,
          style: TextStyle(
            fontWeight: FontWeight.w500,
            color: colorScheme.onSurface,
          )),
      onTap: () async {
        if (isDrawer) {
          await Navigator.of(context).maybePop();
          if (!context.mounted) return;
        }
        if (replace) {
          Navigator.pushReplacementNamed(context, route);
        } else {
          Navigator.pushNamed(context, route);
        }
      },
      contentPadding: EdgeInsets.symmetric(horizontal: isCollapsed ? 16 : 24),
      horizontalTitleGap: isCollapsed ? 0 : 16,
      dense: true,
      minLeadingWidth: 0,
    );
  }

  Widget _buildHeader(BuildContext context, bool isLargeScreen, AppLocalizations loc) {
    double screenWidth = MediaQuery.of(context).size.width;

    double titleFontSize;
    double iconSize;
    double iconButtonPadding;

    if (screenWidth < 400) {
      titleFontSize = 16;
      iconSize = 20;
      iconButtonPadding = 8;
    } else if (screenWidth < 600) {
      titleFontSize = 18;
      iconSize = 24;
      iconButtonPadding = 12;
    } else {
      titleFontSize = 20;
      iconSize = 28;
      iconButtonPadding = 16;
    }

    return Container(
      height: 60,
      padding: EdgeInsets.symmetric(horizontal: iconButtonPadding * 1.5),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4)],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          if (!isLargeScreen)
            IconButton(
              icon: Icon(Icons.menu, size: iconSize),
              color: Theme.of(context).colorScheme.primary,
              onPressed: () {
                _scaffoldKey.currentState?.openDrawer();
              },
              padding: EdgeInsets.all(iconButtonPadding),
              constraints: const BoxConstraints(),
            ),
          Text(
            loc.patientDashboard ?? "Patient Dashboard",
            style: TextStyle(
              fontSize: titleFontSize,
              fontWeight: FontWeight.bold,
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
          Row(
            children: [
              IconButton(
                icon: Icon(Icons.notifications_none, size: iconSize),
                onPressed: () => Navigator.pushNamed(context, '/patient/notifications'),
                color: Theme.of(context).colorScheme.primary,
                padding: EdgeInsets.all(iconButtonPadding),
                constraints: const BoxConstraints(),
              ),
              SizedBox(width: iconButtonPadding / 2),
              PopupMenuButton<String>(
                iconSize: iconSize + 4,
                icon: CircleAvatar(
                  child: Icon(Icons.person, size: iconSize),
                  backgroundColor: Theme.of(context).colorScheme.primary,
                  foregroundColor: Theme.of(context).colorScheme.onPrimary,
                ),
                onSelected: (value) {
                  if (value == 'settings') {
                    Navigator.pushNamed(context, '/patient/settings');
                  } else if (value == 'logout') {
                    Navigator.pushReplacementNamed(context, '/auth/login');
                  }
                },
                itemBuilder: (context) => [
                  PopupMenuItem(value: 'settings', child: Text(loc.settings)),
                  PopupMenuItem(value: 'logout', child: Text(loc.logout ?? "Logout")),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDashboardContent(BuildContext context, AppLocalizations loc) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(loc.testStatusSummary ?? "Test Status Summary",
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          Wrap(
            spacing: 20,
            runSpacing: 12,
            children: [
              _buildStatusItem(loc.completed ?? "Completed", "8", Icons.check_circle, Colors.green),
              _buildStatusItem(loc.pending ?? "Pending", "3", Icons.access_time, Colors.orange),
              _buildStatusItem(loc.cancelled ?? "Cancelled", "1", Icons.cancel, Colors.red),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatusItem(String title, String count, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      width: 220,
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: color.withOpacity(0.1),
            child: Icon(icon, color: color),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(count,
                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              Text(title,
                  style: TextStyle(fontSize: 14, color: color, fontWeight: FontWeight.w500)),
            ],
          ),
        ],
      ),
    );
  }
}
