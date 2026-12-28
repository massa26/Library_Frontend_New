import 'package:flutter/material.dart';

class BookImage extends StatelessWidget {
  final String url;
  final Widget fallback;
  final double? width;
  final double? height;

  const BookImage({
    super.key,
    required this.url,
    required this.fallback,
    this.width,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    if (url.isEmpty) return fallback;

    return Image.network(
      url,
      width: width,
      height: height,
      fit: BoxFit.cover,
      errorBuilder: (_, _, _) => fallback,
    );
  }
}
