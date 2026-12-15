// lib/controllers/home_controller.dart

import 'package:get/get.dart';

import '../models/home_book_model.dart';
import '../services/home_service.dart';

class HomeController extends GetxController {
  final HomeService _homeService;

  HomeController({HomeService? homeService})
    : _homeService = homeService ?? HomeService();

  // Home sections data
  final RxList<HomeBookModel> featuredBooks = <HomeBookModel>[].obs;

  final RxList<HomeBookModel> recentlyAddedBooks = <HomeBookModel>[].obs;

  final RxList<String> categories = <String>[].obs;

  final RxList<HomeBookModel> popularBooks = <HomeBookModel>[].obs;

  // UI states
  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchHomeData();
  }

  Future<void> fetchHomeData() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final results = await Future.wait([
        _homeService.getFeaturedBooks(),
        _homeService.getRecentlyAddedBooks(),
        _homeService.getCategories(),
        _homeService.getPopularBooks(),
      ]);

      featuredBooks.assignAll(results[0] as List<HomeBookModel>);
      recentlyAddedBooks.assignAll(results[1] as List<HomeBookModel>);
      categories.assignAll(results[2] as List<String>);
      popularBooks.assignAll(results[3] as List<HomeBookModel>);
    } catch (e) {
      errorMessage.value = 'Failed to load home data. Please try again.';
    } finally {
      isLoading.value = false;
    }
  }
}
