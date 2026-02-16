import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:untitled9/widgets/notes_button.dart';
import 'package:untitled9/widgets/notes_textfield.dart';

class AddCategory extends StatefulWidget {
  const AddCategory({super.key});

  @override
  State<AddCategory> createState() => _AddCategoryState();
}

class _AddCategoryState extends State<AddCategory> {
  TextEditingController name = TextEditingController();
  GlobalKey<FormState> formState = GlobalKey<FormState>();
  CollectionReference categories =
      FirebaseFirestore.instance.collection('categories');

  addCategory() async {
    if (formState.currentState!.validate()) {
      try {
        // Call the user's CollectionReference to add a new user
        DocumentReference response = await categories.add(
            {"name": name.text, "id": FirebaseAuth.instance.currentUser!.uid});
        name.clear();
        Navigator.of(context).pushNamedAndRemoveUntil("nav", (route) => false);
      } catch (e) {
        print("ERORRRRRRRRRRR $e");
      }
    }
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    name.dispose();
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
                  hintText: "add your category",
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
                title: "Add category",
                textColor: Colors.grey[800]!,
                onPressed: () {
                  addCategory();
                },
              )
            ],
          )),
    );
  }
}
