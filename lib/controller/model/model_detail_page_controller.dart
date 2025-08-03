import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ModelDetailController extends GetxController {
  final int modelId;
  ModelDetailController(this.modelId);
  final SupabaseClient _supabase = Supabase.instance.client;

  final user = Supabase.instance.client.auth.currentUser;
  var isFavoriteModel = false.obs; // RxBool

  @override
  void onInit() {
    super.onInit();
    loadFavoriteStatus(modelId); // تحميل الحالة تلقائياً عند بدء الصفحة
  }

  // تحميل حالة المفضلة عند بدء الصفحة
  Future<void> loadFavoriteStatus(int modelId) async {
    if (user == null) return;
    try {
      final response =
          await _supabase
              .from('Favorite')
              .select()
              .eq('user_id', user!.id)
              .eq('model_id', modelId)
              .maybeSingle();
      isFavoriteModel.value = response != null;
    } catch (e) {
      Get.snackbar("Error during loadFavoriteStatus", e.toString());
    }
  }

  // التبديل بين المفضلة وعدمها
  Future<void> toggleFavorite(int modelId) async {
    if (user == null) {
      Get.snackbar("تسجيل الدخول", "يرجى تسجيل الدخول أولاً");
      return;
    }

    try {
      final response =
          await _supabase
              .from('Favorite')
              .select()
              .eq('user_id', user!.id)
              .eq('model_id', modelId)
              .maybeSingle();

      if (response != null) {
        await _supabase
            .from('Favorite')
            .delete()
            .eq('id', response['id']);
        isFavoriteModel.value = false;
      } else {
        await _supabase.from('Favorite').insert({
          'user_id': user!.id,
          'model_id': modelId,
        });
        isFavoriteModel.value = true;
      }
    } catch (e) {
      Get.snackbar("خطأ", "حدث خطأ أثناء إضافة/إزالة النموذج من المفضلة");
    }
  }

  // دالة للتحقق مما إذا كان النموذج في المفضلة للمستخدم
  Future<bool> isFavorite(int modelId) async {
    if (user == null) {
      return false; // إذا لم يكن المستخدم مسجلاً دخول، لا يمكن تحديد المفضلة
    }

    try {
      // استخدام maybeSingle لتجنب الاستثناء إذا لم يتم العثور على صف
      final response =
          await _supabase
              .from('Favorite')
              .select()
              .eq('user_id', user!.id)
              .eq('model_id', modelId)
              .maybeSingle();

      // إذا كانت هناك استجابة، فهذا يعني أن النموذج في المفضلة
      return response != null;
    } catch (e) {
      // في حالة حدوث أي خطأ أثناء التحقق من المفضلة
      Get.snackbar("Error during isFavorite check", e.toString());

      return false;
    }
  }
}
