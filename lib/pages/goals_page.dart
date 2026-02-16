import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class GoalsPage extends StatefulWidget {
  const GoalsPage({super.key});

  @override
  State<GoalsPage> createState() => _GoalsPageState();
}

class _GoalsPageState extends State<GoalsPage> {
  final String userId = FirebaseAuth.instance.currentUser!.uid;
  final TextEditingController _goalController = TextEditingController();

  // Function to calculate progress (0.0 to 1.0)
  double _calculateProgress(List<QueryDocumentSnapshot> docs) {
    if (docs.isEmpty) return 0.0;
    int completed = docs.where((doc) => doc['isDone'] == true).length;
    return completed / docs.length;
  }

  @override
  Widget build(BuildContext context) {
    String today = DateFormat.MMMMEEEEd().format(DateTime.now());

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.grey[100],
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "My Priorities",
              style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Colors.black),
            ),
            Text(
              today.toUpperCase(),
              style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey[500],
                  letterSpacing: 1.5),
            ),
          ],
        ),
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection("users") // Save under users/uid/goals for privacy
            .doc(userId)
            .collection("goals")
            .orderBy("createdAt", descending: true)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final docs = snapshot.data?.docs ?? [];
          double progress = _calculateProgress(docs);

          return Column(
            children: [
              // 1. Progress Header
              _buildProgressCard(progress, docs.length),

              // 2. The List
              Expanded(
                child: docs.isEmpty
                    ? _buildEmptyState()
                    : ListView.builder(
                  padding: const EdgeInsets.all(20),
                  itemCount: docs.length,
                  itemBuilder: (context, index) {
                    return _buildGoalTile(docs[index]);
                  },
                ),
              ),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.black,
        child: const Icon(Icons.add, color: Colors.white),
        onPressed: () => _showAddGoalDialog(context),
      ),
    );
  }

  // --- Widgets ---

  Widget _buildProgressCard(double progress, int totalTasks) {
    return Container(
      margin: const EdgeInsets.all(20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.deepOrange[900]!, Colors.deepOrange[400]!],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
              color: Colors.deepOrange.withOpacity(0.3),
              blurRadius: 15,
              offset: const Offset(0, 10))
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("Daily Progress",
                    style: TextStyle(color: Colors.white70, fontSize: 14)),
                const SizedBox(height: 5),
                Text(
                  "${(progress * 100).toInt()}% Completed",
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: LinearProgressIndicator(
                    value: progress,
                    backgroundColor: Colors.black26,
                    valueColor: const AlwaysStoppedAnimation(Colors.white),
                    minHeight: 6,
                  ),
                )
              ],
            ),
          ),
          const SizedBox(width: 20),
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
                color: Colors.white24, borderRadius: BorderRadius.circular(15)),
            child: const Icon(Icons.star_rounded, color: Colors.white, size: 30),
          )
        ],
      ),
    );
  }

  Widget _buildGoalTile(QueryDocumentSnapshot doc) {
    bool isDone = doc['isDone'];
    return Dismissible(
      key: Key(doc.id),
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        color: Colors.red[100],
        child: const Icon(Icons.delete, color: Colors.red),
      ),
      onDismissed: (direction) {
        FirebaseFirestore.instance
            .collection("users")
            .doc(userId)
            .collection("goals")
            .doc(doc.id)
            .delete();
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 15),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
                color: Colors.grey.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, 4))
          ],
        ),
        child: ListTile(
          contentPadding:
          const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
          leading: GestureDetector(
            onTap: () {
              FirebaseFirestore.instance
                  .collection("users")
                  .doc(userId)
                  .collection("goals")
                  .doc(doc.id)
                  .update({"isDone": !isDone});
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              height: 28,
              width: 28,
              decoration: BoxDecoration(
                  color: isDone ? Colors.deepOrange[900] : Colors.transparent,
                  border: Border.all(
                      color: isDone ? Colors.deepOrange[900]! : Colors.grey[400]!,
                      width: 2),
                  borderRadius: BorderRadius.circular(8)),
              child: isDone
                  ? const Icon(Icons.check, size: 18, color: Colors.white)
                  : null,
            ),
          ),
          title: Text(
            doc['title'],
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              decoration: isDone ? TextDecoration.lineThrough : null,
              color: isDone ? Colors.grey[400] : Colors.black87,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.flag_outlined, size: 80, color: Colors.grey[300]),
          const SizedBox(height: 10),
          Text("No priorities yet",
              style: TextStyle(color: Colors.grey[500])),
        ],
      ),
    );
  }

  void _showAddGoalDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: const Text("New Priority"),
          content: TextField(
            controller: _goalController,
            autofocus: true,
            decoration: InputDecoration(
              hintText: "e.g., Read 10 pages",
              filled: true,
              fillColor: Colors.grey[100],
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel", style: TextStyle(color: Colors.grey)),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepOrange[900],
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
              onPressed: () {
                if (_goalController.text.isNotEmpty) {
                  FirebaseFirestore.instance
                      .collection("users")
                      .doc(userId)
                      .collection("goals")
                      .add({
                    "title": _goalController.text.trim(),
                    "isDone": false,
                    "createdAt": FieldValue.serverTimestamp(),
                  });
                  _goalController.clear();
                  Navigator.pop(context);
                }
              },
              child: const Text("Add"),
            )
          ],
        );
      },
    );
  }
}