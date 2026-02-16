import 'package:flutter/material.dart';

class NotesTextField extends StatelessWidget {
  const NotesTextField({super.key , required this.hintText, required this.myController, required this.validator});

  final String hintText;
  final TextEditingController myController;
  final String? Function(String?)? validator;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: validator,
      controller: myController,
      decoration: InputDecoration(
        hintText: hintText,
        contentPadding: EdgeInsets.symmetric(horizontal: 25 , vertical: 10),
        filled: true,
        fillColor: Color(0xFFF7E9CC)!,
        // Color(0xFFf9dcce)!,
        border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15)),
        enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide(color:Color(0xFFf9dcce)!)),
        focusedBorder:OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide(color: Colors.deepOrange[900]!)),
      ),
    );
  }
}
