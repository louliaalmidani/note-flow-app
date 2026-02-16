import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:untitled9/widgets/notes_button.dart';
import 'package:untitled9/widgets/notes_textfield.dart';

class AddNote extends StatefulWidget {
  final String docId;
  const AddNote({super.key, required this.docId});

  @override
  State<AddNote> createState() => _AddNoteState();
}

class _AddNoteState extends State<AddNote> {
  TextEditingController note = TextEditingController();
  GlobalKey<FormState> formState = GlobalKey<FormState>();
  bool isLoading = false;

  // 1. Define available colors
  int _selectedColor = 0xFFFFF8E1; // Default Yellow
  final List<int> _colors = [
    0xFFFFF8E1, // Yellow (Default)
    0xFFFFCCBC, // Red/Orange
    0xFFF0F4C3, // Lime Green
    0xFFB3E5FC, // Light Blue
    0xFFE1BEE7, // Lavender
    0xFFCFD8DC, // Grey
  ];

  addNote() async {
    if (formState.currentState!.validate()) {
      setState(() => isLoading = true);
      try {
        CollectionReference notes = FirebaseFirestore.instance
            .collection('categories')
            .doc(widget.docId)
            .collection("notes");

        await notes.add({
          "note": note.text,
          "createdAt": FieldValue.serverTimestamp(),
          "color": _selectedColor, // <--- 2. Save the color!
        });

        if (mounted) Navigator.of(context).pop();
      } catch (e) {
        print("Error: $e");
      } finally {
        if (mounted) setState(() => isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(_selectedColor), // AppBar matches note color!
        title: Text("New Note", style: TextStyle(color: Colors.black)),
        iconTheme: IconThemeData(color: Colors.black),
        elevation: 0,
      ),
      backgroundColor: Color(_selectedColor), // Background matches too
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: formState,
          child: Column(
            children: [
              Expanded(
                child: NotesTextField(
                  hintText: "What are you thinking?",
                  myController: note,
                  validator: (val) => val == null || val.isEmpty ? "Cannot be empty" : null,
                ),
              ),
              // 3. Color Picker Row
              SizedBox(
                height: 60,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: _colors.length,
                  itemBuilder: (context, index) {
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          _selectedColor = _colors[index];
                        });
                      },
                      child: Container(
                        margin: EdgeInsets.symmetric(horizontal: 5),
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: Color(_colors[index]),
                          shape: BoxShape.circle,
                          border: Border.all(
                            // Highlight selected color
                            color: _selectedColor == _colors[index] ? Colors.black : Colors.transparent,
                            width: 2,
                          ),
                          boxShadow: [BoxShadow(blurRadius: 2, color: Colors.black12)],
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 20),
              NotesButton(
                color: Colors.black87,
                borderColor: Colors.black87,
                title: isLoading ? "Saving..." : "Save Note",
                textColor: Colors.white,
                onPressed: isLoading ? () {} : addNote,
              )
            ],
          ),
        ),
      ),
    );
  }
}