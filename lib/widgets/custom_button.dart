// lib/core/widgets/custom_button.dart
import 'package:flutter/material.dart';

import '../core/theme/app_colors.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool isSecondary;
  final Color? backgroundColor;
  final Color? textColor;
  final double height;
  final double? width;

  const CustomButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.isLoading = false,
    this.isSecondary = false,
    this.backgroundColor,
    this.textColor,
    this.height = 52,
    this.width = double.infinity,
  });

  @override
  Widget build(BuildContext context) {
    final Color effectiveBg =
        backgroundColor ??
        (isSecondary ? AppColors.primary50 : AppColors.primary);
    final Color effectiveText =
        textColor ?? (isSecondary ? AppColors.primary : AppColors.white);

    return SizedBox(
      width: width,
      height: height,
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: effectiveBg,
          foregroundColor: effectiveText,
          disabledBackgroundColor: effectiveBg.withValues(alpha: 0.6),
          elevation: 0,
          shape: const StadiumBorder(),
        ),
        child: isLoading
            ? SizedBox(
                width: 22,
                height: 22,
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                  color: effectiveText,
                ),
              )
            : Text(
                text,
                style: Theme.of(context).textTheme.titleMedium
                    ?.copyWith(color: effectiveText),
              ),
      ),
    );
  }
}
