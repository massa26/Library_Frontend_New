import 'dart:math' as math;

import 'package:flutter/material.dart';

/// Network book cover, decoded no larger than needed to save memory.
class BookImage extends StatelessWidget {
  const BookImage({
    super.key,
    required this.url,
    required this.fallback,
    this.width,
    this.height,
  });

  final String url;
  final Widget fallback;
  final double? width;
  final double? height;

  static double _finiteOr(double? value, double fallback) =>
      value != null && value.isFinite ? value : fallback;

  @override
  Widget build(BuildContext context) {
    if (url.isEmpty) return fallback;

    final ratio = MediaQuery.devicePixelRatioOf(context);

    return LayoutBuilder(
      builder: (context, constraints) {
        final boxWidth = _finiteOr(width, constraints.maxWidth);
        final boxHeight = _finiteOr(height, constraints.maxHeight);
        // Twice the height keeps landscape sources (up to 2:1) sharp with
        // BoxFit.cover.
        final target = math.max(boxWidth, boxHeight * 2) * ratio;

        return Image.network(
          url,
          width: width,
          height: height,
          fit: BoxFit.cover,
          cacheWidth: target.isFinite ? target.round() : null,
          errorBuilder: (_, _, _) => fallback,
        );
      },
    );
  }
}
