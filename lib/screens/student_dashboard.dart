import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'student_courses_page.dart';
import 'student_timetable_page.dart';
import 'student_message_page.dart';

class StudentDashboard extends StatelessWidget {
  const StudentDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Student Dashboard"),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => FirebaseAuth.instance.signOut(),
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _StudentCard(
              title: "My Courses",
              icon: Icons.book,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const StudentCoursesPage()),
              ),
            ),
            _StudentCard(
              title: "My Timetable",
              icon: Icons.schedule,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const StudentTimetablePage()),
              ),
            ),
            _StudentCard(
              title: "Message Admin",
              icon: Icons.message,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const StudentMessagePage()),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StudentCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final VoidCallback onTap;

  const _StudentCard({required this.title, required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(icon),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}
