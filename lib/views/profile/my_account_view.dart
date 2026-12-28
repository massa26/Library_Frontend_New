// lib/views/profile/my_account_view.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:frontend/controllers/my_account_controller.dart';
import 'package:frontend/core/theme/app_colors.dart';
import 'package:frontend/widgets/custom_app_bar.dart';
import 'package:frontend/widgets/custom_button.dart';
import 'package:frontend/widgets/custom_text_field.dart';

class MyAccountView extends GetView<MyAccountController> {
  const MyAccountView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: 'My Account'),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Form(
                  key: controller.formKey,
                  child: Column(
                    children: [
                      Stack(
                        clipBehavior: Clip.none,
                        alignment: Alignment.center,
                        children: [
                          Container(
                            height: 68,
                            width: double.infinity,
                            color: AppColors.primary50,
                          ),
                          Positioned(
                            top: 22,
                            child: Obx(() {
                              final String? url = controller.avatarUrl.value;
                              final bool hasAvatar =
                                  url != null && url.isNotEmpty;
                              return CircleAvatar(
                                radius: 46,
                                backgroundColor: AppColors.primaryLight,
                                child: hasAvatar
                                    ? ClipOval(
                                        child: Image.network(
                                          url,
                                          width: 92,
                                          height: 92,
                                          fit: BoxFit.cover,
                                          errorBuilder: (_, _, _) => const Icon(
                                            Icons.person_rounded,
                                            size: 46,
                                            color: AppColors.primary,
                                          ),
                                        ),
                                      )
                                    : const Icon(
                                        Icons.person_rounded,
                                        size: 46,
                                        color: AppColors.primary,
                                      ),
                              );
                            }),
                          ),
                        ],
                      ),
                      const SizedBox(height: 58),
                      TextButton(
                        onPressed: () => _showChangePictureSheet(context),
                        child: Text(
                          'Change Picture',
                          style: Theme.of(context).textTheme.titleMedium
                              ?.copyWith(
                                color: AppColors.primary,
                                fontWeight: FontWeight.w600,
                              ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24),
                        child: Column(
                          children: [
                            CustomTextField(
                              label: 'Name',
                              hint: 'Enter your name',
                              controller: controller.nameController,
                              validator: controller.validateName,
                            ),
                            const SizedBox(height: 20),
                            CustomTextField(
                              label: 'Phone Number',
                              hint: 'Enter your phone number',
                              controller: controller.phoneController,
                              keyboardType: TextInputType.phone,
                              textInputAction: TextInputAction.done,
                              prefixIcon: const Icon(
                                Icons.phone_outlined,
                                color: AppColors.primary,
                                size: 22,
                              ),
                              validator: controller.validatePhone,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
              child: Obx(
                () => CustomButton(
                  text: 'Save Changes',
                  isLoading: controller.isSaving.value,
                  onPressed: controller.saveChanges,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showChangePictureSheet(BuildContext context) {
    Get.bottomSheet(
      SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Change Profile Picture',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 16),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const CircleAvatar(
                  backgroundColor: AppColors.primary50,
                  child: Icon(
                    Icons.photo_library_outlined,
                    color: AppColors.primary,
                  ),
                ),
                title: const Text('Select Sample Photo'),
                onTap: () => controller.selectAvatarUrl(
                  'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=300',
                ),
              ),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const CircleAvatar(
                  backgroundColor: AppColors.primary50,
                  child: Icon(Icons.person_off_outlined, color: AppColors.red),
                ),
                title: const Text('Remove Photo'),
                onTap: () => controller.selectAvatarUrl(null),
              ),
            ],
          ),
        ),
      ),
      backgroundColor: AppColors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
    );
  }
}
