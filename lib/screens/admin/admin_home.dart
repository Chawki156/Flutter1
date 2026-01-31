import 'package:flutter/material.dart';
import '../../widgets/app_drawer.dart';

import '../manage_students_page.dart';
import '../manage_courses_page.dart';
import '../manage_timetable_page.dart';
import '../admin_messages_page.dart';

class AdminHome extends StatelessWidget {
  const AdminHome({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        drawer: const AppDrawer(role: 'admin'),
        appBar: AppBar(
          title: const Text("Admin"),
          bottom: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.people), text: "Students"),
              Tab(icon: Icon(Icons.book), text: "Courses"),
              Tab(icon: Icon(Icons.schedule), text: "Timetable"),
              Tab(icon: Icon(Icons.message), text: "Messages"),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            ManageStudentsPage(),
            ManageCoursesPage(),
            ManageTimetablePage(),
            AdminMessagesPage(),
          ],
        ),
      ),
    );
  }
}
