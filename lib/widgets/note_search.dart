import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:untitled9/notes/edit_note.dart';

class NoteSearch extends SearchDelegate {
  final List<QueryDocumentSnapshot> notes;
  final String categoryId;

  NoteSearch({required this.notes, required this.categoryId});

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      IconButton(
        icon: Icon(Icons.clear),
        onPressed: () {
          query = '';
        },
      )
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      icon: Icon(Icons.arrow_back),
      onPressed: () {
        close(context, null);
      },
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    return buildSuggestions(context);
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    // 1. Filter logic
    final List<QueryDocumentSnapshot> filteredNotes = notes.where((note) {
      final String content = note['note'].toString().toLowerCase();
      final String searchLower = query.toLowerCase();
      return content.contains(searchLower);
    }).toList();

    if (filteredNotes.isEmpty) {
      return Center(child: Text("No results found"));
    }

    // 2. Show the same Masonry Grid for consistency
    return MasonryGridView.count(
      padding: const EdgeInsets.all(10),
      crossAxisCount: 2,
      mainAxisSpacing: 10,
      crossAxisSpacing: 10,
      itemCount: filteredNotes.length,
      itemBuilder: (context, index) {
        final doc = filteredNotes[index];
        int colorCode = (doc.data() as Map).containsKey('color') ? doc['color'] : 0xFFFFF8E1;

        return InkWell(
          onTap: () {
            // Allow editing from search results!
            Navigator.of(context).push(MaterialPageRoute(
                builder: (context) => EditNote(
                    noteDocId: doc.id,
                    categoryDocId: categoryId,
                    oldNote: doc['note'])));
          },
          child: Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: Color(colorCode),
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: Colors.black12),
            ),
            child: Text(
              "${doc['note']}",
              maxLines: 4,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 16, color: Colors.grey[800]),
            ),
          ),
        );
      },
    );
  }
}