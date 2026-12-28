// lib/views/auth/widgets/kitabi_logo_icon.dart
import 'package:flutter/material.dart';
import 'package:frontend/core/theme/app_colors.dart';

class KitabiLogoIcon extends StatelessWidget {
  final double width;
  final double height;
  final Color color;

  const KitabiLogoIcon({
    super.key,
    this.width = 88,
    this.height = 70,
    this.color = AppColors.white,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(width, height),
      painter: _OpenBookPainter(color: color),
    );
  }
}

class _OpenBookPainter extends CustomPainter {
  final Color color;

  const _OpenBookPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;
    final double gap = w * 0.06;
    final double halfW = (w - gap) / 2;

    final Paint fillPaint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final Paint strokePaint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..strokeJoin = StrokeJoin.round;

    // Left page
    final Path leftPage = Path()
      ..moveTo(0, h * 0.14)
      ..quadraticBezierTo(halfW * 0.5, 0, halfW, h * 0.14)
      ..lineTo(halfW, h * 0.94)
      ..quadraticBezierTo(halfW * 0.5, h * 0.80, 0, h * 0.94)
      ..close();

    // Right page
    final double rightStart = halfW + gap;
    final Path rightPage = Path()
      ..moveTo(rightStart, h * 0.14)
      ..quadraticBezierTo(rightStart + halfW * 0.5, 0, w, h * 0.14)
      ..lineTo(w, h * 0.94)
      ..quadraticBezierTo(
        rightStart + halfW * 0.5,
        h * 0.80,
        rightStart,
        h * 0.94,
      )
      ..close();

    canvas.drawPath(leftPage, fillPaint);
    canvas.drawPath(leftPage, strokePaint);
    canvas.drawPath(rightPage, fillPaint);
    canvas.drawPath(rightPage, strokePaint);
  }

  @override
  bool shouldRepaint(covariant _OpenBookPainter oldDelegate) =>
      oldDelegate.color != color;
}
