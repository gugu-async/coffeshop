import 'package:flutter/material.dart';

class ExtendedOptionPainter extends CustomPainter {
  final Color color;
  ExtendedOptionPainter({required this.color});
  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final Path path = Path()
      ..quadraticBezierTo(
        size.width * 0.03,
        size.height * 0.5,
        size.width * 0.1,
        size.height * 0.5,
      )
      ..lineTo(size.width * 0.41, size.height * 0.5)
      ..quadraticBezierTo(
        size.width * 0.425,
        size.height * 0.5,
        size.width * 0.45,
        size.height * 0.19,
      )
      ..arcToPoint(
        Offset(size.width * 0.55, size.height * 0.2),
        radius: const Radius.circular(23.5),
      )
      ..quadraticBezierTo(
        size.width * 0.58,
        size.height * 0.5,
        size.width * 0.6,
        size.height * 0.5,
      )
      ..lineTo(size.width * 0.9, size.height * 0.5)
      ..quadraticBezierTo(
        size.width * 0.97,
        size.height * 0.5,
        size.width * 1,
        size.height * 0,
      )
      ..lineTo(size.width, size.height + 1)
      ..lineTo(0, size.height + 1)
      ..lineTo(0, 0);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(ExtendedOptionPainter oldDelegate) => false;

  @override
  bool shouldRebuildSemantics(ExtendedOptionPainter oldDelegate) => false;
}
