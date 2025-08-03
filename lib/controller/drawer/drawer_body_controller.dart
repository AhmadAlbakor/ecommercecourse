// ملف: lib/controller/user_controller.dart
import 'package:ecommercecourse/controller/model/model_controller.dart';
import 'package:ecommercecourse/core/constant/routes.dart';

import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class DrawerBodyController extends GetxController {
  final modelController = Get.find<ModelController>();

  goToLatestUpdates() {
    modelController.onTitleChanged.value = true;
    modelController.fetchModels();
    Get.offNamed(AppRoute.homeScreen);
  }

  goToListFavorites() {
    final user = Supabase.instance.client.auth.currentUser;
    if (user != null) {
      modelController.selectedFilter.value = 'all';
      modelController.minPrice.value = 0.0;
      modelController.maxPrice.value = 500.0;
      modelController.fetchFavoriteModels(user.id);
      modelController.onTitleChanged.value = false;
    }
  }
  goToSettingPage(){
    Get.toNamed(AppRoute.settingsPage);
  }
    goToDownloadPage(){
    Get.toNamed(AppRoute.downloadsPage);
  }
  
  

}
