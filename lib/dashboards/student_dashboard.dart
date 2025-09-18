// student_dashboard.dart
import 'package:flutter/material.dart';
import 'package:timeltableai/dashboards/app_scaffold.dart';
import 'package:timeltableai/pages/studentpages/student_profile_page.dart';
import 'package:timeltableai/utils/generatedtimetables.dart';

class StudentDashboard extends StatelessWidget {
  const StudentDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final navItems = [
      NavItem(
        icon: Icons.calendar_today_rounded,
        label: "Timetables",
        page: const GeneratedTimetablePage(),
      ),
      NavItem(
        icon: Icons.person_rounded,
        label: "Profile",
        page: const StudentProfilePage(),
      ),
    ];

    return AppScaffold(items: navItems);
  }
}
