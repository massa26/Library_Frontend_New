// lib/controllers/favorites_controller.dart
import 'package:get/get.dart';
import 'package:frontend/core/routes/app_routes.dart';
import 'package:frontend/core/theme/app_colors.dart';
import 'package:frontend/models/book_model.dart';
import 'package:frontend/services/profile_service.dart';

class FavoritesController extends GetxController {
  final ProfileService _profileService;

  FavoritesController(this._profileService);

  final RxList<BookModel> favorites = <BookModel>[].obs;
  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchFavorites();
  }

  Future<void> fetchFavorites() async {
    try {
      isLoading.value = true;
      final List<BookModel> list = await _profileService.getFavorites();
      favorites.assignAll(list);
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to load favorites',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.red,
        colorText: AppColors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> toggleFavorite(BookModel book) async {
    try {
      favorites.removeWhere((b) => b.id == book.id);
      await _profileService.removeFavorite(book.id);
    } catch (e) {
      favorites.add(book);
      Get.snackbar(
        'Error',
        'Could not remove book from favorites',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.red,
        colorText: AppColors.white,
      );
    }
  }

  void openBookDetails(BookModel book) {
    Get.toNamed(AppRoutes.bookDetails, arguments: book);
  }
}