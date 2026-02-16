import 'package:flutter/material.dart';

class AuthPasswordField extends StatefulWidget {
  const AuthPasswordField({
    super.key,
    required this.hintText,
    required this.myController,
    required this.validator,
  });

  final String hintText;
  final TextEditingController myController;
  final String? Function(String?)? validator;

  @override
  _AuthPasswordFieldState createState() => _AuthPasswordFieldState();
}

class _AuthPasswordFieldState extends State<AuthPasswordField> {
  bool _secureText = true;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.myController,
      validator: widget.validator,
      obscureText: _secureText,
      textInputAction: TextInputAction.done, // Closes keyboard on submit
      decoration: InputDecoration(
        suffixIcon: IconButton(
          onPressed: () {
            setState(() {
              _secureText = !_secureText;
            });
          },
          icon: Icon(
            _secureText ? Icons.visibility_off : Icons.visibility,
          ),
          color: Colors.deepOrange[900],
        ),
        hintText: widget.hintText,
        contentPadding: const EdgeInsets.symmetric(horizontal: 25, vertical: 20),
        filled: true,
        fillColor: const Color(0xFFFAE6D1),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: const BorderSide(color: Color(0xFFF9DCCE)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: BorderSide(color: Colors.deepOrange[900]!, width: 2),
        ),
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