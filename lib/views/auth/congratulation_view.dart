import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:frontend/controllers/congratulation_controller.dart';
import 'package:frontend/core/constants/app_assets.dart';
import 'package:frontend/core/theme/app_colors.dart';
import 'package:frontend/widgets/custom_button.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CongratulationView extends GetView<CongratulationController> {
  const CongratulationView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SvgPicture.asset(
                  AppAssets.congratulation,
                  width: 170,
                  fit: BoxFit.contain,
                  errorBuilder: (_, __, ___) => const Icon(
                    Icons.celebration_rounded,
                    size: 96,
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(height: 32),
                Text(
                  'Congratulation!',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: 12),
                Text(
                  'Your account is complete, please enjoy the\nbest books from us.',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.grey500,
                        height: 1.5,
                      ),
                ),
                const SizedBox(height: 40),
                CustomButton(
                  text: 'Get Started',
                  onPressed: controller.getStarted,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}