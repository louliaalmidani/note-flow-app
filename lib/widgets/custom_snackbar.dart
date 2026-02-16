import 'package:awesome_snackbar_content/awesome_snackbar_content.dart';
import 'package:flutter/material.dart';

void showCustomSnackBar({
  required BuildContext context,
  required String title,
  required String message,
  required ContentType contentType, // success, failure, warning, help
  required Color color,
}) {
  final snackBar = SnackBar(
    elevation: 0,
    behavior: SnackBarBehavior.floating,
    backgroundColor: Colors.transparent,
    content: AwesomeSnackbarContent(
      color: color,
      title: title,
      titleTextStyle: TextStyle(fontWeight: FontWeight.bold , color: Colors.deepOrange[900]! , fontSize: 20),
      message: message,
      messageTextStyle: TextStyle(fontSize: 15),
      contentType: contentType,

    ),
  );

  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(snackBar);
}
