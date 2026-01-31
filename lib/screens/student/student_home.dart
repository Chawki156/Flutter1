import 'package:flutter/material.dart';
import '../../widgets/app_drawer.dart';

import '../student_courses_page.dart';
import '../student_timetable_page.dart';
import '../student_message_page.dart';
import '../profile_page.dart';

class StudentHome extends StatefulWidget {
  const StudentHome({super.key});

  @override
  State<StudentHome> createState() => _StudentHomeState();
}

class _StudentHomeState extends State<StudentHome> {
  int index = 0;

  final pages = const [
    StudentCoursesPage(),
    StudentTimetablePage(),
    StudentMessagePage(),
    ProfilePage(),
  ];

  final titles = const [
    "Courses",
    "Timetable",
    "Message Admin",
    "Profile",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const AppDrawer(role: 'student'),
      appBar: AppBar(title: Text("Student • ${titles[index]}")),
      body: pages[index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,
        onTap: (i) => setState(() => index = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.book), label: "Courses"),
          BottomNavigationBarItem(icon: Icon(Icons.schedule), label: "Timetable"),
          BottomNavigationBarItem(icon: Icon(Icons.message), label: "Message"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}
