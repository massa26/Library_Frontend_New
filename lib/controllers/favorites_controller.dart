import 'package:frontend/core/routes/app_routes.dart';
import 'package:frontend/core/theme/app_colors.dart';
import 'package:frontend/models/book.dart';
import 'package:frontend/services/profile_service.dart';
import 'package:get/get.dart';

class FavoritesController extends GetxController {
  final ProfileService _profileService;

  FavoritesController(this._profileService);

  final RxList<Book> favorites = <Book>[].obs;
  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchFavorites();
  }

  Future<void> fetchFavorites() async {
    try {
      isLoading.value = true;
      favorites.assignAll(await _profileService.getFavorites());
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

  bool isBookFavorite(Book book) {
    final targetTitle = book.title.trim().toLowerCase();
    return favorites.any(
      (item) =>
          item.id == book.id || item.title.trim().toLowerCase() == targetTitle,
    );
  }

  Future<void> toggleFavorite(Book book, {bool showFeedback = false}) async {
    final targetTitle = book.title.trim().toLowerCase();
    final existingIndex = favorites.indexWhere(
      (item) =>
          item.id == book.id || item.title.trim().toLowerCase() == targetTitle,
    );

    if (existingIndex != -1) {
      final removed = favorites.removeAt(existingIndex);
      try {
        await _profileService.removeFavorite(removed.id);
        if (showFeedback) {
          Get.snackbar(
            'Removed',
            '${book.title} removed from favorites',
            snackPosition: SnackPosition.BOTTOM,
          );
        }
      } catch (e) {
        favorites.insert(existingIndex, removed);
        Get.snackbar(
          'Error',
          'Could not remove book from favorites',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: AppColors.red,
          colorText: AppColors.white,
        );
      }
    } else {
      favorites.insert(0, book);
      try {
        await _profileService.addFavorite(book);
        if (showFeedback) {
          Get.snackbar(
            'Added to Favorites',
            '${book.title} added to your favorites',
            snackPosition: SnackPosition.BOTTOM,
          );
        }
      } catch (e) {
        favorites.removeWhere((item) => item.id == book.id);
        Get.snackbar(
          'Error',
          'Could not add book to favorites',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: AppColors.red,
          colorText: AppColors.white,
        );
      }
    }
  }

  void clearLocal() {
    favorites.clear();
  }

  void openBookDetails(Book book) {
    Get.toNamed(AppRoutes.bookDetails, arguments: book);
  }
}
