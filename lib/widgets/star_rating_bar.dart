import 'package:flutter/material.dart';
import 'package:frontend/core/theme/app_colors.dart';

class StarRatingBar extends StatelessWidget {
  final double rating;
  final double starSize;

  const StarRatingBar({super.key, required this.rating, this.starSize = 20});

  @override
  Widget build(BuildContext context) {
    final int filledStars = rating.round().clamp(0, 5);

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        ...List.generate(5, (index) {
          return Padding(
            padding: const EdgeInsets.only(right: 4),
            child: Icon(
              Icons.star_rounded,
              size: starSize,
              color: index < filledStars ? AppColors.yellow : AppColors.grey300,
            ),
          );
        }),
        const SizedBox(width: 4),
        Text(
          '(${rating.toStringAsFixed(1)})',
          style: Theme.of(context).textTheme.titleSmall
              ?.copyWith(letterSpacing: 0),
        ),
      ],
    );
  }
}
