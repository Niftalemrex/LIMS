import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';

class SupportDashboard extends StatefulWidget {
  const SupportDashboard({super.key});

  @override
  State<SupportDashboard> createState() => _SupportDashboardState();
}

class _SupportDashboardState extends State<SupportDashboard> {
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
              child: _buildSidebar(context, isCollapsed: false, isDrawer: true),
            ),
          ),
          body: Row(
            children: [
              if (isLargeScreen)
                AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  width: isSidebarCollapsed ? 70 : 220,
                  color: Theme.of(context).colorScheme.surface,
                  child: _buildSidebar(context, isCollapsed: isSidebarCollapsed),
                ),
              Expanded(
                child: Column(
                  children: [
                    _buildHeader(context, isLargeScreen, loc),
                    Expanded(child: _buildMainContent(context, loc)),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
  Widget _buildSidebar(BuildContext context, {required bool isCollapsed, bool isDrawer = false}) {
    final loc = AppLocalizations.of(context)!;

    return Column(
      children: [
        const SizedBox(height: 24),
        if (!isDrawer)
          Align(
            alignment: Alignment.topRight,
            child: IconButton(
              icon: Icon(isCollapsed ? Icons.menu : Icons.menu_open),
              onPressed: () {
                setState(() => isSidebarCollapsed = !isSidebarCollapsed);
              },
            ),
          ),
        const SizedBox(height: 16),
        _buildSidebarItem(context, Icons.dashboard, loc.dashboard, '/support/dashboard', isCollapsed, isDrawer),
        _buildSidebarItem(context, Icons.message, loc.supportTickets ?? "Tickets", '/support/tickets', isCollapsed, isDrawer),
        _buildSidebarItem(context, Icons.groups, loc.teamManagement ?? "Team", '/support/team-management', isCollapsed, isDrawer), // Correct route here
        _buildSidebarItem(context, Icons.chat, loc.chat ?? "Chat", '/support/chat', isCollapsed, isDrawer),
        _buildSidebarItem(context, Icons.inventory, loc.inventory ?? "Inventory", '/support/inventory', isCollapsed, isDrawer),
        _buildSidebarItem(context, Icons.warning, loc.systemAlerts ?? "System Alerts", '/support/alerts', isCollapsed, isDrawer),
        _buildSidebarItem(context, Icons.shopping_cart, loc.reorders ?? "Reorders", '/support/reorders', isCollapsed, isDrawer),
        _buildSidebarItem(context, Icons.person, loc.profile ?? "Profile", '/support/profile', isCollapsed, isDrawer),
        _buildSidebarItem(context, Icons.settings, loc.settings, '/support/settings', isCollapsed, isDrawer),
        const Spacer(),
        _buildSidebarItem(context, Icons.logout, loc.logout ?? "Logout", '/auth/login', isCollapsed, isDrawer, replace: true),
        const SizedBox(height: 16),
      ],
    );
  }

  Widget _buildSidebarItem(BuildContext context, IconData icon, String label, String route,
      bool isCollapsed, bool isDrawer, {bool replace = false}) {
    final colorScheme = Theme.of(context).colorScheme;

    return ListTile(
      leading: Icon(icon, color: colorScheme.primary),
      title: isCollapsed
          ? null
          : Text(label, style: TextStyle(color: colorScheme.onSurface, fontWeight: FontWeight.w500)),
      onTap: () async {
        if (isDrawer) await Navigator.of(context).maybePop();
        if (!context.mounted) return;
        replace ? Navigator.pushReplacementNamed(context, route) : Navigator.pushNamed(context, route);
      },
      contentPadding: EdgeInsets.symmetric(horizontal: isCollapsed ? 16 : 24),
      horizontalTitleGap: isCollapsed ? 0 : 16,
      dense: true,
      minLeadingWidth: 0,
    );
  }

  Widget _buildHeader(BuildContext context, bool isLargeScreen, AppLocalizations loc) {
    double screenWidth = MediaQuery.of(context).size.width;
    double titleFontSize = screenWidth < 400 ? 16 : screenWidth < 600 ? 18 : 20;
    double iconSize = screenWidth < 400 ? 20 : screenWidth < 600 ? 24 : 28;
    double iconButtonPadding = screenWidth < 400 ? 8 : screenWidth < 600 ? 12 : 16;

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
              onPressed: () => _scaffoldKey.currentState?.openDrawer(),
              color: Theme.of(context).colorScheme.primary,
              padding: EdgeInsets.all(iconButtonPadding),
              constraints: const BoxConstraints(),
            ),
          Text(
            loc.supportDashboard ?? "Support Dashboard",
            style: TextStyle(fontSize: titleFontSize, fontWeight: FontWeight.bold),
          ),
          Row(
            children: [
              IconButton(
                icon: Icon(Icons.notifications_none, size: iconSize),
                onPressed: () => Navigator.pushNamed(context, '/support/notifications'),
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
                    Navigator.pushNamed(context, '/support/settings');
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

  Widget _buildMainContent(BuildContext context, AppLocalizations loc) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(loc.openPatientQueries ?? "Open Patient Queries",
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          _buildStatusItem("John Doe", "Question about test results", "Pending", Colors.orange),
          _buildStatusItem("Jane Smith", "Appointment reschedule", "In Progress", Colors.blue),
          _buildStatusItem("Michael Brown", "Billing inquiry", "Resolved", Colors.green),
        ],
      ),
    );
  }

  Widget _buildStatusItem(String name, String query, String status, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceVariant,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          const Icon(Icons.person, size: 32),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
                Text(query),
              ],
            ),
          ),
          Text(status, style: TextStyle(fontWeight: FontWeight.bold, color: color)),
        ],
      ),
    );
  }
}
