import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../routes.dart';

class AppDrawer extends StatelessWidget {
  final String role; // 'admin' or 'student'
  const AppDrawer({super.key, required this.role});

  @override
  Widget build(BuildContext context) {
    final items = <_DrawerItem>[
      _DrawerItem("Home", Icons.home, role == 'admin' ? AppRoutes.adminHome : AppRoutes.studentHome),
      if (role == 'admin') ...[
        _DrawerItem("Students", Icons.people, AppRoutes.manageStudents),
        _DrawerItem("Courses", Icons.book, AppRoutes.manageCourses),
        _DrawerItem("Timetable", Icons.schedule, AppRoutes.manageTimetable),
        _DrawerItem("Messages", Icons.message, AppRoutes.adminMessages),
      ] else ...[
        _DrawerItem("Courses", Icons.book, AppRoutes.studentCourses),
        _DrawerItem("Timetable", Icons.schedule, AppRoutes.studentTimetable),
        _DrawerItem("Message Admin", Icons.message, AppRoutes.studentMessage),
      ],
      _DrawerItem("Profile", Icons.person, AppRoutes.profile),
      _DrawerItem("Settings", Icons.settings, AppRoutes.settings),
    ];

    return Drawer(
      child: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 8),
            ListTile(
              leading: const CircleAvatar(child: Icon(Icons.school)),
              title: const Text("Student Manager"),
              subtitle: Text(role.toUpperCase()),
            ),
            const Divider(),
            Expanded(
              child: ListView.builder(
                itemCount: items.length,
                itemBuilder: (_, i) {
                  final it = items[i];
                  return ListTile(
                    leading: Icon(it.icon),
                    title: Text(it.title),
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.pushReplacementNamed(context, it.route);
                    },
                  );
                },
              ),
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text("Logout"),
              onTap: () async {
                Navigator.pop(context);
                await FirebaseAuth.instance.signOut();
                if (context.mounted) {
                  Navigator.pushNamedAndRemoveUntil(context, AppRoutes.login, (_) => false);
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _DrawerItem {
  final String title;
  final IconData icon;
  final String route;
  _DrawerItem(this.title, this.icon, this.route);
}
