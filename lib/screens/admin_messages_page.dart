import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AdminMessagesPage extends StatelessWidget {
  const AdminMessagesPage({super.key});

  Future<void> _markRead(String id) async {
    await FirebaseFirestore.instance.collection("messages").doc(id).update({"read": true});
  }

  @override
  Widget build(BuildContext context) {
    final stream = FirebaseFirestore.instance
        .collection("messages")
        .orderBy("createdAt", descending: true)
        .snapshots();

    return Scaffold(
      appBar: AppBar(title: const Text("Messages")),
      body: StreamBuilder<QuerySnapshot>(
        stream: stream,
        builder: (context, snap) {
          if (!snap.hasData) return const Center(child: CircularProgressIndicator());
          final docs = snap.data!.docs;
          if (docs.isEmpty) return const Center(child: Text("No messages"));

          return ListView.builder(
            itemCount: docs.length,
            itemBuilder: (_, i) {
              final d = docs[i];
              final data = d.data() as Map<String, dynamic>;
              final read = data["read"] == true;

              return Card(
                child: ListTile(
                  title: Text(data["fromName"] ?? "Student"),
                  subtitle: Text(data["text"] ?? ""),
                  trailing: Icon(read ? Icons.done : Icons.mark_email_unread),
                  onTap: () => _markRead(d.id),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
