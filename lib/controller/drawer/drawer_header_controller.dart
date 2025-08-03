import 'package:ecommercecourse/data/model/model_profile.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class DrawerHeaderController extends GetxController {
  final supabase = Supabase.instance.client;

  var profile = Rxn<Profile>();
  var showAuthButton = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchUserData();
  }

  Future<void> logout() async {
    profile.value = null;
  }

  Future<void> fetchUserData() async {
  final user = supabase.auth.currentUser;
  if (user != null) {
    try {
      final response = await supabase
          .from('profiles')
          .select()
          .eq('id', user.id)
          .limit(1)
          .maybeSingle();

      if (response != null) {
        profile.value = Profile.fromMap(response);
      } else {
        Get.snackbar("تنبيه", "لا توجد بيانات ملف شخصي لهذا المستخدم");
      }
    } catch (e) {
      Get.snackbar("خطأ في جلب بيانات المستخدم", e.toString());
    }
  } else {
    Get.snackbar("غير مسجل", "لا يوجد مستخدم مسجل حالياً");
  }
}

}
