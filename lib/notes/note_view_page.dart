import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:intl/intl.dart';
import 'package:untitled9/notes/add_note.dart';
import 'package:untitled9/notes/edit_note.dart';
import 'package:untitled9/widgets/note_search.dart'; // Ensure this file exists

class NoteViewPage extends StatelessWidget {
  final String categoryId;
  final String categoryName;

  const NoteViewPage({
    super.key,
    required this.categoryId,
    this.categoryName = "Notes",
  });

  @override
  Widget build(BuildContext context) {
    // 1. The StreamBuilder wraps the SCAFFOLD so 'data' is available for the Search Bar
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance
          .collection("categories")
          .doc(categoryId)
          .collection("notes")
          .orderBy("createdAt", descending: true)
          .snapshots(),
      builder: (context, snapshot) {
        // Handle Loading
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(color: Colors.deepOrange),
            ),
          );
        }

        // Handle Error
        if (snapshot.hasError) {
          return const Scaffold(
            body: Center(child: Text("Something went wrong")),
          );
        }

        // Get Data Safely
        final data = snapshot.data?.docs ?? [];

        return Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            backgroundColor: Colors.white,
            elevation: 0,
            iconTheme: const IconThemeData(color: Colors.black),
            title: Text(
              categoryName,
              style: const TextStyle(
                  color: Colors.black, fontWeight: FontWeight.bold),
            ),
            actions: [
              // 2. Search Button (Now has access to 'data')
              IconButton(
                icon: const Icon(Icons.search),
                onPressed: () {
                  showSearch(
                    context: context,
                    delegate: NoteSearch(notes: data, categoryId: categoryId),
                  );
                },
              )
            ],
          ),
          floatingActionButton: FloatingActionButton(
            backgroundColor: Colors.deepOrange[900],
            onPressed: () {
              Navigator.of(context).push(MaterialPageRoute(
                builder: (context) => AddNote(docId: categoryId),
              ));
            },
            child: const Icon(Icons.add, color: Colors.white),
          ),
          // 3. The Body (Uses the same 'data' variable)
          body: data.isEmpty
              ? Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.edit_note, size: 80, color: Colors.grey[300]),
                const SizedBox(height: 10),
                Text("No notes here yet.",
                    style: TextStyle(color: Colors.grey[500])),
              ],
            ),
          )
              : MasonryGridView.count(
            padding: const EdgeInsets.all(10),
            crossAxisCount: 2,
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            itemCount: data.length,
            itemBuilder: (context, index) {
              return _buildStaggeredNoteCard(context, data[index]);
            },
          ),
        );
      },
    );
  }

  // ✅ Helper Method (Outside build, inside class)
  Widget _buildStaggeredNoteCard(

      BuildContext context, QueryDocumentSnapshot doc) {

    // 1. Safe Date Parsing
    Timestamp? t;
    try {
      t = doc['createdAt'] as Timestamp?;
    } catch (e) {
      t = null;
    }

    String dateStr =
    t != null ? DateFormat.yMMMd().format(t.toDate()) : "Just now";

    // 2. Safe Color Parsing
    int colorCode;
    try {
      colorCode = doc['color'] is int ? doc['color'] : 0xFFFFF8E1;
    } catch (e) {
      colorCode = 0xFFFFF8E1; // Default to yellow if error
    }

    return InkWell(
      onTap: () {
        Navigator.of(context).push(MaterialPageRoute(
            builder: (context) => EditNote(
                noteDocId: doc.id,
                categoryDocId: categoryId,
                oldNote: doc['note'])));
      },
      borderRadius: BorderRadius.circular(15),
      child: Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Color(colorCode), // Apply Color
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: Colors.black12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "${doc['note']}",
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey[800],
                height: 1.4,
              ),
            ),
            const SizedBox(height: 15),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  dateStr,
                  style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                ),
                InkWell(
                  onTap: () async {
                    // Delete Logic
                    try {
                      await FirebaseFirestore.instance
                          .collection("categories")
                          .doc(categoryId)
                          .collection("notes")
                          .doc(doc.id)
                          .delete();
                    } catch (e) {
                      print("Error deleting: $e");
                    }
                  },
                  child: Icon(Icons.delete_outline,
                      size: 20, color: Colors.grey[600]),
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}