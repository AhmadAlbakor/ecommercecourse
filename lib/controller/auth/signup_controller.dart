import 'package:ecommercecourse/core/constant/routes.dart';
import 'package:ecommercecourse/core/controllrt_database_supabase/auth_controllrtdart.dart';
import 'package:flutter/cupertino.dart';

import 'package:get/get.dart';

abstract class SignUpController extends GetxController {
  signUp();
  goToSignIn();
}

class SignUpControllerImp extends SignUpController {
  GlobalKey<FormState> formState = GlobalKey<FormState>();

  late TextEditingController username;
  late TextEditingController email;
  late TextEditingController password;

  bool isShowPassword = true;
  final authController =
      Get.find<AuthControllerSupabase>(); // استدعاء الـ AuthController

var isLoading = false.obs;
  showPassword() {
    isShowPassword = isShowPassword == true ? false : true;
    update();
  }

  @override
Future<void> signUp() async {
  if (!formState.currentState!.validate()) return;
  isLoading.value = true;

  final authController = Get.find<AuthControllerSupabase>();
  final success = await authController.signUp(
    email.text.trim(),
    password.text.trim(),
    username.text.trim(),
  );

  isLoading.value = false;

  if (success) {
    Get.offAllNamed(AppRoute.successSignup); // أو أي شاشة تأكيد
  }
}


  @override
  goToSignIn() {
    Get.offNamed(AppRoute.login);
  }

  @override
  void onInit() {
    email = TextEditingController();
    password = TextEditingController();
    username = TextEditingController();
    super.onInit();
  }

  @override
  void dispose() {
    email.dispose();
    password.dispose();
    username.dispose();
    super.dispose();
  }
}
