import 'package:get/get.dart';

/// Loading and error state shared by every data controller.
abstract class AsyncController extends GetxController {
  final isLoading = true.obs;
  final errorMessage = ''.obs;

  /// Fetches the controller's data.
  Future<void> fetch();

  @override
  void onInit() {
    super.onInit();
    load();
  }

  Future<void> load() async {
    isLoading.value = true;
    errorMessage.value = '';
    try {
      await fetch();
    } catch (error, stackTrace) {
      Get.log('$runtimeType failed: $error\n$stackTrace', isError: true);
      errorMessage.value = 'Failed to load data. Please try again.';
    } finally {
      isLoading.value = false;
    }
  }
}
