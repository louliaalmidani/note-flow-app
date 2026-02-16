// widgets/background_wave.dart
import 'package:flutter/material.dart';

class BackgroundWave extends StatelessWidget {
  final double height;
  const BackgroundWave({super.key, required this.height});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: double.infinity,
      child: CustomPaint(
        painter: _MultiWavePainter(),
      ),
    );
  }
}

class _MultiWavePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    // We use Theme colors to make it dynamic
    // First Wave
    final paint1 = Paint()
      ..color = Colors.deepOrange[900]!
      ..style = PaintingStyle.fill;

    Path path1 = Path();
    path1.lineTo(0, size.height - 50);
    path1.quadraticBezierTo(size.width / 4, size.height, size.width / 2, size.height - 50);
    path1.quadraticBezierTo(3 * size.width / 4, size.height - 100, size.width, size.height - 50);
    path1.lineTo(size.width, 0);
    path1.close();
    canvas.drawPath(path1, paint1);

    // Second Wave
    final paint2 = Paint()
      ..color = Colors.deepOrange[900]!.withOpacity(0.5)
      ..style = PaintingStyle.fill;
    Path path2 = Path();
    path2.lineTo(0, size.height - 30);
    path2.quadraticBezierTo(size.width / 4, size.height + 20, size.width / 2, size.height - 30);
    path2.quadraticBezierTo(3 * size.width / 4, size.height - 80, size.width, size.height - 30);
    path2.lineTo(size.width, 0);
    path2.close();
    canvas.drawPath(path2, paint2);

    // Third Wave
    final paint3 = Paint()
      ..color = Colors.orange[200]!.withOpacity(0.25)
      ..style = PaintingStyle.fill;
    Path path3 = Path();
    path3.lineTo(0, size.height - 10);
    path3.quadraticBezierTo(size.width / 4, size.height + 40, size.width / 2, size.height - 10);
    path3.quadraticBezierTo(3 * size.width / 4, size.height - 60, size.width, size.height - 10);
    path3.lineTo(size.width, 0);
    path3.close();
    canvas.drawPath(path3, paint3);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}