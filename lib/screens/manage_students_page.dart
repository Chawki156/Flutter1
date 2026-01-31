import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ManageStudentsPage extends StatelessWidget {
  const ManageStudentsPage({super.key});

  Future<void> _addStudent(BuildContext context) async {
    final name = TextEditingController();
    final email = TextEditingController();
    final level = TextEditingController();

    final ok = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Add Student"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: name, decoration: const InputDecoration(labelText: "Name")),
            const SizedBox(height: 10),
            TextField(controller: email, decoration: const InputDecoration(labelText: "Email")),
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

    await FirebaseFirestore.instance.collection("students").add({
      "name": name.text.trim(),
      "email": email.text.trim(),
      "level": level.text.trim(),
      "createdAt": FieldValue.serverTimestamp(),
    });
  }

  Future<void> _delete(String id) async {
    await FirebaseFirestore.instance.collection("students").doc(id).delete();
  }

  @override
  Widget build(BuildContext context) {
    final stream = FirebaseFirestore.instance
        .collection("students")
        .orderBy("createdAt", descending: true)
        .snapshots();

    return Scaffold(
      appBar: AppBar(title: const Text("Manage Students")),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFFD32F2F),
        onPressed: () => _addStudent(context),
        child: const Icon(Icons.add, color: Colors.white),
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: stream,
        builder: (context, snap) {
          if (!snap.hasData) return const Center(child: CircularProgressIndicator());
          final docs = snap.data!.docs;
          if (docs.isEmpty) return const Center(child: Text("No students yet"));

          return ListView.builder(
            itemCount: docs.length,
            itemBuilder: (_, i) {
              final d = docs[i];
              final data = d.data() as Map<String, dynamic>;
              return Card(
                child: ListTile(
                  title: Text(data["name"] ?? ""),
                  subtitle: Text("${data["email"] ?? ""} • ${data["level"] ?? ""}"),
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
