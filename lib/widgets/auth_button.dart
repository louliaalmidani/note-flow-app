import 'package:flutter/material.dart';

class AuthButton extends StatelessWidget {
  const AuthButton({
    super.key,
    required this.color,
    required this.borderColor,
    required this.title,
    required this.textColor,
    required this.onPressed,
    this.isLoading = false, // New feature!
  });

  final Color borderColor;
  final Color color;
  final String title;
  final Color textColor;
  final VoidCallback onPressed;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity, // Responsive: Fills parent width
      height: 60, // A comfortable touch target height
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed, // Disable if loading
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: textColor,
          elevation: 5,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
            side: BorderSide(color: borderColor, width: 2.0),
          ),
        ),
        child: isLoading
            ? const SizedBox(
          height: 24,
          width: 24,
          child: CircularProgressIndicator(
            strokeWidth: 3,
            color: Colors.white,
          ),
        )
            : Text(
          title,
          style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold
          ),
        ),
      ),
    );
  }
}