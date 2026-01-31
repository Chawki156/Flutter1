import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class StudentMessagePage extends StatefulWidget {
  const StudentMessagePage({super.key});

  @override
  State<StudentMessagePage> createState() => _StudentMessagePageState();
}

class _StudentMessagePageState extends State<StudentMessagePage> {
  final msg = TextEditingController();
  bool sending = false;

  Future<void> send() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;
    if (msg.text.trim().isEmpty) return;

    setState(() => sending = true);

    final userDoc = await FirebaseFirestore.instance.collection("users").doc(user.uid).get();
    final fromName = (userDoc.data()?["name"] as String?) ?? "Student";

    await FirebaseFirestore.instance.collection("messages").add({
      "fromUid": user.uid,
      "fromName": fromName,
      "text": msg.text.trim(),
      "read": false,
      "createdAt": FieldValue.serverTimestamp(),
    });

    msg.clear();
    setState(() => sending = false);

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Message sent ✅")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Message Admin")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: msg,
              maxLines: 4,
              decoration: const InputDecoration(labelText: "Your message"),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: sending ? null : send,
                child: Text(sending ? "Sending..." : "Send"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
