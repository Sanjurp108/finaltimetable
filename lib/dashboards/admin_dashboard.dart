import 'package:flutter/material.dart';
import 'package:timeltableai/dashboards/app_scaffold.dart';
import 'package:timeltableai/pages/adminpages/admin_home.dart';
import 'package:timeltableai/pages/adminpages/admin_profile.dart';
import 'package:timeltableai/utils/generatedtimetables.dart';

class AdminDashboard extends StatelessWidget {
  const AdminDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    // Define the navigation items in a clean list
    final navItems = [
      NavItem(
        icon: Icons.calendar_today_rounded,
        label: "Timetables",
        page: const GeneratedTimetablePage(),
      ),
      NavItem(
        icon: Icons.dashboard_rounded,
        label: "Home",
        page: const AdminHomePage(),
      ),
      NavItem(
        icon: Icons.person_rounded,
        label: "Profile",
        page: const AdminProfilePage(),
      ),
    ];

    // The AppScaffold builds the entire UI, including the custom nav bar
    return AppScaffold(items: navItems);
  }
}