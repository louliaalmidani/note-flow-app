import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:untitled9/categories/edit_category.dart';
import 'package:untitled9/notes/note_view_page.dart';
import 'package:untitled9/widgets/custom_dialog.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final String userId = FirebaseAuth.instance.currentUser!.uid;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.grey[100],
        title: Text(
          "My Folders",
          style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Colors.grey[900]),
        ),
        centerTitle: false,
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: Colors.deepOrange[900],
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text("New Folder", style: TextStyle(color: Colors.white)),
        onPressed: () {
          Navigator.of(context).pushNamed("add");
        },
      ),
      body: StreamBuilder<QuerySnapshot>(
        // Listen to changes in real-time
        stream: FirebaseFirestore.instance
            .collection("categories")
            .where("id", isEqualTo: userId)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return const Center(child: Text("Something went wrong"));
          }
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(
                child: CircularProgressIndicator(color: Colors.deepOrange[900]));
          }

          final data = snapshot.data!.docs;

          if (data.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.folder_off_outlined,
                      size: 80, color: Colors.orange[200]),
                  const SizedBox(height: 20),
                  Text(
                    "No folders yet",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            );
          }

          return GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 15,
              mainAxisSpacing: 15,
              childAspectRatio: 1.1, // Makes the cards slightly wider
            ),
            itemCount: data.length,
            itemBuilder: (context, index) {
              return _buildCategoryCard(context, data[index]);
            },
          );
        },
      ),
    );
  }

  Widget _buildCategoryCard(BuildContext context, QueryDocumentSnapshot doc) {
    return InkWell(
      onTap: () {
        Navigator.of(context).push(MaterialPageRoute(
            builder: (context) => NoteViewPage(categoryId: doc.id, categoryName: doc['name'])));
      },
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, 5),
            )
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Icon(Icons.folder_rounded,
                    size: 40, color: Colors.orange[300]),
                PopupMenuButton(
                  icon: Icon(Icons.more_vert, color: Colors.grey[400]),
                  onSelected: (value) async {
                    if (value == 'edit') {
                      Navigator.of(context).push(MaterialPageRoute(
                          builder: (context) => EditCategory(
                            docId: doc.id,
                            oldName: doc['name'],
                          )));
                    } else if (value == 'delete') {
                      _showDeleteDialog(doc.id);
                    }
                  },
                  itemBuilder: (context) => [
                    const PopupMenuItem(
                      value: 'edit',
                      child: Text("Edit"),
                    ),
                    const PopupMenuItem(
                      value: 'delete',
                      child: Text("Delete", style: TextStyle(color: Colors.red)),
                    ),
                  ],
                )
              ],
            ),
            const Spacer(),
            Text(
              "${doc['name']}",
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              "Tap to view notes",
              style: TextStyle(fontSize: 12, color: Colors.grey[500]),
            )
          ],
        ),
      ),
    );
  }

  void _showDeleteDialog(String docId) {
    showDialog(
      context: context,
      builder: (context) => CustomDialog(
        title: "Delete Folder?",
        content: "This will delete the folder and all notes inside it.",
        icon: Icons.warning_amber_rounded,
        iconColor: Colors.red,
        cancelText: "Cancel",
        confirmText: "Delete",
        onCancel: () => Navigator.pop(context),
        onConfirm: () async {
          await FirebaseFirestore.instance
              .collection("categories")
              .doc(docId)
              .delete();
          Navigator.pop(context); // Close dialog
        },
      ),
    );
  }
}