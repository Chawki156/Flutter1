import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ManageCoursesPage extends StatelessWidget {
  const ManageCoursesPage({super.key});

  Future<void> _addCourse(BuildContext context) async {
    final title = TextEditingController();
    final teacher = TextEditingController();
    final level = TextEditingController();

    final ok = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Add Course"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: title, decoration: const InputDecoration(labelText: "Title")),
            const SizedBox(height: 10),
            TextField(controller: teacher, decoration: const InputDecoration(labelText: "Teacher")),
            const SizedBox(height: 10),
            TextField(controller: level, decoration: const InputDecoration(labelText: "Level (ex: L1)")),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text("Cancel")),
          ElevatedButton(onPressed: () => Navigator.pop(context, true), child: const Text("Add")),
        ],
      ),
    );

    if (ok != true) return;

    await FirebaseFirestore.instance.collection("courses").add({
      "title": title.text.trim(),
      "teacher": teacher.text.trim(),
      "level": level.text.trim(),
      "createdAt": FieldValue.serverTimestamp(),
    });
  }

  Future<void> _delete(String id) async {
    await FirebaseFirestore.instance.collection("courses").doc(id).delete();
  }

  @override
  Widget build(BuildContext context) {
    final stream = FirebaseFirestore.instance
        .collection("courses")
        .orderBy("createdAt", descending: true)
        .snapshots();

    return Scaffold(
      appBar: AppBar(title: const Text("Manage Courses")),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFFD32F2F),
        onPressed: () => _addCourse(context),
        child: const Icon(Icons.add, color: Colors.white),
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: stream,
        builder: (context, snap) {
          if (!snap.hasData) return const Center(child: CircularProgressIndicator());
          final docs = snap.data!.docs;
          if (docs.isEmpty) return const Center(child: Text("No courses yet"));

          return ListView.builder(
            itemCount: docs.length,
            itemBuilder: (_, i) {
              final d = docs[i];
              final data = d.data() as Map<String, dynamic>;
              return Card(
                child: ListTile(
                  title: Text(data["title"] ?? ""),
                  subtitle: Text("${data["teacher"] ?? ""} • ${data["level"] ?? ""}"),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () => _delete(d.id),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
