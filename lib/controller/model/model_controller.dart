import 'package:ecommercecourse/data/model/model_3d.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ModelController extends GetxController {
  final models = <Model3D>[].obs;
  final filteredModels = <Model3D>[].obs;
  final selectedFilter = 'all'.obs;
  final minPrice = 0.0.obs;
  final maxPrice = 500.0.obs;
  final isLoading = false.obs;
  final isGridView = true.obs;
  final onTitleChanged = true.obs;

  final _client = Supabase.instance.client;

  @override
  void onInit() {
    super.onInit();
    fetchModels();
  }

  Future<void> fetchModels() async {
    isLoading.value = true;
    try {
      final response = await _client
          .from('models')
          .select()
          .range(0, 10);

      models.assignAll(response.map((e) => Model3D.fromJson(e)).cast<Model3D>());
      applyFilters();
    } catch (e) {
      Get.snackbar("خطأ", "فشل في تحميل المجسمات");
    } finally {
      isLoading.value = false;
    }
  }

  void applyFilters({String? category, double? min, double? max}) {
    if (category != null) selectedFilter.value = category;
    if (min != null) minPrice.value = min;
    if (max != null) maxPrice.value = max;

    filteredModels.assignAll(
      models.where((model) {
        final matchesCategory = selectedFilter.value == 'all' || model.category == selectedFilter.value;
        final matchesPrice = model.price >= minPrice.value && model.price <= maxPrice.value;
        return matchesCategory && matchesPrice;
      }),
    );
  }

  void toggleViewMode() {
    isGridView.toggle();
  }

  Future<void> refreshFavoritesIfLoggedIn() async {
    final user = _client.auth.currentUser;
    if (user != null && !onTitleChanged.value) {
      await fetchFavoriteModels(user.id);
    }
  }

  Future<void> fetchFavoriteModels(String userId) async {
    isLoading.value = true;
    try {
      final favoriteIds = await _client
          .from('Favorite')
          .select('model_id')
          .eq('user_id', userId) as List;

      final ids = favoriteIds.map((e) => e['model_id'] as int).toList();

      if (ids.isEmpty) {
        models.clear();
        applyFilters();
        return;
      }

      final response = await _client
          .from('models')
          .select()
          .filter('id', 'in', '(${ids.join(',')})');

      models.assignAll(response.map((e) => Model3D.fromJson(e)).cast<Model3D>());
      applyFilters();
    } catch (_) {
      Get.snackbar("خطأ", "فشل في تحميل المفضلات");
      models.clear();
      applyFilters();
    } finally {
      isLoading.value = false;
    }
  }
}
