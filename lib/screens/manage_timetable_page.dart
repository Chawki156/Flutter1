import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ManageTimetablePage extends StatelessWidget {
  const ManageTimetablePage({super.key});

  Future<void> _addEntry(BuildContext context) async {
    final day = TextEditingController();
    final start = TextEditingController();
    final end = TextEditingController();
    final courseTitle = TextEditingController();
    final room = TextEditingController();
    final level = TextEditingController();

    final ok = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Add Timetable Entry"),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(controller: day, decoration: const InputDecoration(labelText: "Day (Mon/Tue...)")),
              const SizedBox(height: 10),
              TextField(controller: start, decoration: const InputDecoration(labelText: "Start (08:00)")),
              const SizedBox(height: 10),
              TextField(controller: end, decoration: const InputDecoration(labelText: "End (10:00)")),
              const SizedBox(height: 10),
              TextField(controller: courseTitle, decoration: const InputDecoration(labelText: "Course title")),
              const SizedBox(height: 10),
              TextField(controller: room, decoration: const InputDecoration(labelText: "Room")),
              const SizedBox(height: 10),
              TextField(controller: level, decoration: const InputDecoration(labelText: "Level (ex: L1)")),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text("Cancel")),
          ElevatedButton(onPressed: () => Navigator.pop(context, true), child: const Text("Add")),
        ],
      ),
    );

    if (ok != true) return;

    await FirebaseFirestore.instance.collection("timetable").add({
      "day": day.text.trim(),
      "start": start.text.trim(),
      "end": end.text.trim(),
      "courseTitle": courseTitle.text.trim(),
      "room": room.text.trim(),
      "level": level.text.trim(),
      "createdAt": FieldValue.serverTimestamp(),
    });
  }

  Future<void> _delete(String id) async {
    await FirebaseFirestore.instance.collection("timetable").doc(id).delete();
  }

  @override
  Widget build(BuildContext context) {
    final stream = FirebaseFirestore.instance
        .collection("timetable")
        .orderBy("createdAt", descending: true)
        .snapshots();

    return Scaffold(
      appBar: AppBar(title: const Text("Manage Timetable")),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFFD32F2F),
        onPressed: () => _addEntry(context),
        child: const Icon(Icons.add, color: Colors.white),
      ),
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
                  title: Text("${data["day"] ?? ""} • ${data["start"] ?? ""} - ${data["end"] ?? ""}"),
                  subtitle: Text("${data["courseTitle"] ?? ""} • Room ${data["room"] ?? ""} • ${data["level"] ?? ""}"),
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
