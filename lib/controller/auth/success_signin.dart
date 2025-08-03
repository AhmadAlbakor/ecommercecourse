import 'package:ecommercecourse/core/constant/routes.dart';
import 'package:get/get.dart';

abstract class SuccessSignInController extends GetxController {
  goToPageHome();
}

class SuccessSignInControllerImp extends SuccessSignInController {
  @override
  goToPageHome() {
    Get.offAllNamed(AppRoute.homeScreen);
  }
}
