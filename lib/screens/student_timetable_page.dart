import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class StudentTimetablePage extends StatelessWidget {
  const StudentTimetablePage({super.key});

  @override
  Widget build(BuildContext context) {
    final stream = FirebaseFirestore.instance
        .collection("timetable")
        .orderBy("createdAt", descending: true)
        .snapshots();

    return Scaffold(
      appBar: AppBar(title: const Text("Timetable")),
      body: StreamBuilder<QuerySnapshot>(
        stream: stream,
        builder: (context, snap) {
          if (!snap.hasData) return const Center(child: CircularProgressIndicator());
          final docs = snap.data!.docs;
          if (docs.isEmpty) return const Center(child: Text("No timetable entries"));

          return ListView.builder(
            itemCount: docs.length,
            itemBuilder: (_, i) {
              final d = docs[i];
              final data = d.data() as Map<String, dynamic>;
              return Card(
                child: ListTile(
                  title: Text("${data["day"] ?? ""} • ${data["start"] ?? ""}-${data["end"] ?? ""}"),
                  subtitle: Text("${data["courseTitle"] ?? ""} • Room ${data["room"] ?? ""} • ${data["level"] ?? ""}"),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
