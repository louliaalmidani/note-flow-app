import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:untitled9/widgets/notes_button.dart';
import 'package:untitled9/widgets/notes_textfield.dart';

class EditCategory extends StatefulWidget {
  final String docId;
  final String oldName;

  const EditCategory({super.key, required this.docId, required this.oldName});

  @override
  State<EditCategory> createState() => _EditCategoryState();
}

GlobalKey<FormState> formState = GlobalKey<FormState>();

class _EditCategoryState extends State<EditCategory> {
  late TextEditingController name;

  CollectionReference categories =
      FirebaseFirestore.instance.collection('categories');

  editCategory() async {
    if (formState.currentState!.validate()) {
      try { await categories.doc(widget.docId).update({"name": name.text});
        Navigator.of(context).pushNamedAndRemoveUntil("nav", (route) => false);
      } catch (e) {
        print("ERORRRRRRRRRRR $e");
      }
    }
  }
 @override
  void initState() {
    name=TextEditingController(text: widget.oldName);
    super.initState();
  }
  @override
  void dispose() {
    name.dispose();
    super.dispose();

  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepOrange[900],
        title: Text(
          "Add your category",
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
                  hintText: "",
                  myController: name,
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
                title: "Save Edits",
                textColor: Colors.grey[800]!,
                onPressed: () {
                  editCategory();
                },
              )
            ],
          )),
    );
  }
}
