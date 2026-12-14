// lib/core/widgets/custom_search_bar.dart
import 'package:flutter/material.dart';

import '../core/theme/app_colors.dart';

class CustomSearchBar extends StatelessWidget {
  final TextEditingController? controller;
  final String hint;
  final bool readOnly;
  final bool showClearButton;
  final VoidCallback? onTap;
  final VoidCallback? onClear;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;

  const CustomSearchBar({
    super.key,
    this.controller,
    this.hint = 'Search',
    this.readOnly = false,
    this.showClearButton = false,
    this.onTap,
    this.onClear,
    this.onChanged,
    this.onSubmitted,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      readOnly: readOnly,
      onTap: onTap,
      onChanged: onChanged,
      onSubmitted: onSubmitted,
      textInputAction: TextInputAction.search,
      style: Theme.of(context).textTheme.bodyLarge,
      decoration: InputDecoration(
        hintText: hint,
        prefixIcon: const Icon(
          Icons.search,
          color: AppColors.grey400,
          size: 22,
        ),
        suffixIcon: showClearButton
            ? IconButton(
                onPressed: onClear,
                icon: const Icon(
                  Icons.cancel,
                  color: AppColors.grey400,
                  size: 20,
                ),
              )
            : null,
      ),
    );
  }
}
