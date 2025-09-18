import 'package:flutter/material.dart';
import 'package:timeltableai/dashboards/app_scaffold.dart';
import 'package:timeltableai/pages/facultypages/faculty_profile_page.dart';
import 'package:timeltableai/utils/generatedtimetables.dart';

class FacultyDashboard extends StatelessWidget {
  const FacultyDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    // Define the navigation items in a clean list
    final navItems = [
      NavItem(
        icon: Icons.calendar_today_rounded,
        label: "Home",
        // Replace the placeholder with the actual FacultyHomePage
        page: const GeneratedTimetablePage(),
      ),
      NavItem(
        icon: Icons.person_rounded,
        label: "Profile",
        page: const FacultyProfilePage(),
      ),
    ];

    // The AppScaffold builds the entire UI, including the custom nav bar
    return AppScaffold(items: navItems);
  }
}