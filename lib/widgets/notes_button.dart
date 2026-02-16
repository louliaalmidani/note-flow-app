import 'package:flutter/material.dart';

class NotesButton extends StatelessWidget {
  const NotesButton({super.key , required this.color, required this.borderColor , required this.title , required this.textColor ,required this.onPressed});

  final Color borderColor;
  final Color color;
  final String title;
  final Color textColor;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      onPressed: onPressed,
      height: 50,
      minWidth: 40,
      elevation: 10,
      hoverColor: Colors.black54,
      shape: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: BorderSide(
            color: borderColor,
            width: 4.0,
          )
      ),
      colorBrightness: Brightness.light,
      color:color,
      child: Text(
        title,
        style: TextStyle(color: textColor ,fontSize: 20 ),),
    );
  }
}
