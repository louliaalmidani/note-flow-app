import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:untitled9/notes/note_view_page.dart';
import 'package:untitled9/widgets/notes_button.dart';
import 'package:untitled9/widgets/notes_textfield.dart';

class EditNote extends StatefulWidget {
  final String noteDocId;
  final String categoryDocId;
  final String oldNote;

  const EditNote(
      {super.key,
      required this.noteDocId,
      required this.categoryDocId,
      required this.oldNote});

  @override
  State<EditNote> createState() => _EditNoteState();
}

GlobalKey<FormState> formState = GlobalKey<FormState>();

class _EditNoteState extends State<EditNote> {
  late TextEditingController note;

  editNote() async {
    CollectionReference notes = FirebaseFirestore.instance
        .collection('categories')
        .doc(widget.categoryDocId)
        .collection("notes");
    if (formState.currentState!.validate()) {
      try {
        await notes.doc(widget.noteDocId).update({
          "note": note.text,
        });
        // note.clear();
        Navigator.of(context).pushReplacement(MaterialPageRoute(
          builder: (context) => NoteViewPage(categoryId: widget.categoryDocId),
        ));
      } catch (e) {
        print("ERORRRRRRRRRRR $e");
      }
    }
  }

  @override
  void dispose() {
    // TODO: implement dispose
    note.dispose();
    super.dispose();
  }

  @override
  void initState() {
    note = TextEditingController(text: widget.oldNote);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepOrange[900],
        title: Text(
          "Add your Note",
          style: TextStyle(fontSize: 19),
        ),
      ),
      body: Form(
          key: formState,
          child: Column(
            children: [
              Container(
                padding: EdgeInsets.symmetric(vertical: 35, horizontal: 30),
                child: NotesTextField(
                  hintText: "add your note",
                  myController: note,
                  validator: (val) {
                    if (val == null || val.isEmpty) {
                      return "Can't be empty";
                    }
                    return null; // Must return null when valid
                  },
                ),
              ),
              NotesButton(
                color: Colors.orange[100]!,
                borderColor: Colors.grey[800]!,
                title: "Save",
                textColor: Colors.grey[800]!,
                onPressed: () {
                  editNote();
                  print(widget.categoryDocId);
                  print(widget.noteDocId);
                },
              )
            ],
          )),
    );
  }
}
