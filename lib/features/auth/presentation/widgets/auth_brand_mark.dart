import 'package:flutter/material.dart';

import '../../../../core/theme/venuz_colors.dart';

/// Venuza pass mark from the login hero reference.
class AuthBrandMark extends StatelessWidget {
  const AuthBrandMark({super.key, required this.size});

  final double size;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size.square(size),
      painter: const _AuthBrandMarkPainter(),
    );
  }
}

class _AuthBrandMarkPainter extends CustomPainter {
  const _AuthBrandMarkPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final stroke = Paint()
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..strokeWidth = size.width * 0.1
      ..color = VenuzaColors.primary;

    final path = Path()
      ..moveTo(size.width * 0.17, size.height * 0.21)
      ..lineTo(size.width * 0.5, size.height * 0.79)
      ..lineTo(size.width * 0.83, size.height * 0.21);
    canvas.drawPath(path, stroke);

    final arc = Paint()
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeWidth = size.width * 0.07
      ..color = VenuzaColors.secondary;
    final arcPath = Path()
      ..moveTo(size.width * 0.31, size.height * 0.48)
      ..cubicTo(
        size.width * 0.41,
        size.height * 0.425,
        size.width * 0.59,
        size.height * 0.425,
        size.width * 0.69,
        size.height * 0.48,
      );
    canvas.drawPath(arcPath, arc);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
