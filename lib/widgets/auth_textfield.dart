import 'package:flutter/material.dart';

class AuthTextField extends StatelessWidget {
  const AuthTextField({
    super.key,
    required this.hintText,
    required this.myController,
    required this.suffixIcon,
    this.validator,
    this.keyboardType = TextInputType.text,
  });

  final String hintText;
  final TextEditingController myController;
  final Icon suffixIcon;
  final String? Function(String?)? validator;
  final TextInputType keyboardType;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: myController,
      validator: validator,
      keyboardType: keyboardType,
      textInputAction: TextInputAction.next, // Moves focus to next field
      decoration: InputDecoration(
        suffixIcon: suffixIcon,
        suffixIconColor: Colors.deepOrange[900],
        hintText: hintText,
        contentPadding: const EdgeInsets.symmetric(horizontal: 25, vertical: 20), // More vertical breathing room
        filled: true,
        fillColor: const Color(0xFFFAE6D1), // Fixed color syntax

        // Default Border (when not clicked)
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30), // Match button radius
          borderSide: const BorderSide(color: Color(0xFFF9DCCE)),
        ),

        // Focused Border (when typing)
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: BorderSide(color: Colors.deepOrange[900]!, width: 2),
        ),

        // Error Border (when validation fails)
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: const BorderSide(color: Colors.red),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: const BorderSide(color: Colors.red, width: 2),
        ),
      ),
    );
  }
}