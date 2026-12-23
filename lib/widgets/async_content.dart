import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/async_controller.dart';
import 'empty_state_widget.dart';
import 'loading_widget.dart';

/// Shows loading and error states, then [builder] once data is ready.
class AsyncContent extends StatelessWidget {
  const AsyncContent({
    super.key,
    required this.controller,
    required this.builder,
  });

  final AsyncController controller;
  final WidgetBuilder builder;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.isLoading.value) return const LoadingWidget();

      final error = controller.errorMessage.value;
      if (error.isEmpty) return builder(context);

      return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          EmptyStateWidget(icon: Icons.cloud_off_rounded, title: error),
          TextButton(onPressed: controller.load, child: const Text('Retry')),
        ],
      );
    });
  }
}
