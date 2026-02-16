// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/material.dart';
// import 'package:google_sign_in/google_sign_in.dart' show GoogleSignIn;
// // import 'package:google_sign_in/google_sign_in.dart';
//
// class WavyHeader extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Stack(
//       children: [
//         Container(
//           height: 200, // Height of the waves
//           child: CustomPaint(
//             painter: MultiWavePainter(),
//             child: Container(),
//           ),
//         ),
//         Center(
//           child:
//          TextButton(onPressed: () async {
//            GoogleSignIn googleSignIn = GoogleSignIn();
//            googleSignIn.disconnect();
//            await FirebaseAuth.instance.signOut();
//            print("============logged outt");
//            Navigator.of(context).pushNamedAndRemoveUntil("login", (route) => false);
//          },child: Text("Loggggout "),)
//
//         ),
//       ],
//     );
//   }
// }
//
// class MultiWavePainter extends CustomPainter {
//   @override
//   void paint(Canvas canvas, Size size) {
//     // First Wave (Deep Orange)
//     final paint1 = Paint()
//       ..color = Colors.deepOrange[900]!
//       ..style = PaintingStyle.fill;
//     Path path1 = Path();
//     path1.lineTo(0, size.height - 50);
//     path1.quadraticBezierTo(
//         size.width / 4, size.height, size.width / 2, size.height - 50);
//     path1.quadraticBezierTo(
//         3 * size.width / 4, size.height - 100, size.width, size.height - 50);
//     path1.lineTo(size.width, 0);
//     path1.close();
//     canvas.drawPath(path1, paint1);
//
//     // Second Wave (Semi-transparent)
//     final paint2 = Paint()
//       ..color = Colors.deepOrange[900]!.withOpacity(0.5)
//       ..style = PaintingStyle.fill;
//     Path path2 = Path();
//     path2.lineTo(0, size.height - 30);
//     path2.quadraticBezierTo(
//         size.width / 4, size.height + 20, size.width / 2, size.height - 30);
//     path2.quadraticBezierTo(
//         3 * size.width / 4, size.height - 80, size.width, size.height - 30);
//     path2.lineTo(size.width, 0);
//     path2.close();
//     canvas.drawPath(path2, paint2);
//
//     // Third Wave (Lightest)
//     final paint3 = Paint()
//       ..color = Colors.deepOrange[900]!.withOpacity(0.25)
//       ..style = PaintingStyle.fill;
//     Path path3 = Path();
//     path3.lineTo(0, size.height - 10);
//     path3.quadraticBezierTo(
//         size.width / 4, size.height + 40, size.width / 2, size.height - 10);
//     path3.quadraticBezierTo(
//         3 * size.width / 4, size.height - 60, size.width, size.height - 10);
//     path3.lineTo(size.width, 0);
//     path3.close();
//     canvas.drawPath(path3, paint3);
//   }
//
//   @override
//   bool shouldRepaint(covariant CustomPainter oldDelegate) {
//     return false;
//   }
// }
