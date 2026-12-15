import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/theme/app_colors.dart';
import '../../widgets/empty_state_widget.dart';

class AlertsPage extends StatelessWidget {
  const AlertsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            SizedBox(
              height: 58,
              child: Row(
                children: [
                  const SizedBox(width: 18),
                  GestureDetector(
                    onTap: () => Get.back(),
                    child: const Icon(
                      Icons.arrow_back,
                      size: 22,
                      color: AppColors.grey900,
                    ),
                  ),
                  const Expanded(
                    child: Center(
                      child: Text(
                        'Notification',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 40),
                ],
              ),
            ),

            // Empty State
            const Expanded(
              child: Center(
                child: EmptyStateWidget(
                  icon: Icons.notifications_none_rounded,
                  title: 'There is no notifications',
                  subtitle: '',
                  iconColor: AppColors.grey200,
                  showCircleBackground: false,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
