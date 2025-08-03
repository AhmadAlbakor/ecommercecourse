//file login_controller
import 'package:ecommercecourse/core/constant/routes.dart';
import 'package:ecommercecourse/core/controllrt_database_supabase/auth_controllrtdart.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
// تأكد من مسار الملف الصحيح

abstract class LoginController extends GetxController {
  login();
  goToSignUp();
  goToForgetPassword();
  goToHomeScreen();
}

class LoginControllerImp extends LoginController {
  GlobalKey<FormState> formState = GlobalKey<FormState>();
  late TextEditingController email;
  late TextEditingController password;
  bool isShowPassword = true;

  final authController =
      Get.find<AuthControllerSupabase>(); // استدعاء الـ AuthController
var isLoading = false.obs;
  showPassword() {
    isShowPassword = !isShowPassword;
    update();
  }

  @override


Future<void> login() async {
  if (!formState.currentState!.validate()) return;

  isLoading.value = true;
  final auth = Get.find<AuthControllerSupabase>();

  final success = await auth.login(email.text.trim(), password.text.trim());
  isLoading.value = false;

  if (success) {
    goToHomeScreen();
  }
}

  @override
  goToSignUp() {
    Get.offNamed(AppRoute.signUp);
  }
  @override
  goToHomeScreen() {
    Get.offNamed(AppRoute.homeScreen);
  }
  

  @override
  goToForgetPassword() {
    Get.offNamed(AppRoute.forgetPassword);
  }

  @override
  void onInit() {
    email = TextEditingController();
    password = TextEditingController();
    super.onInit();
  }

  @override
  void dispose() {
    email.dispose();
    password.dispose();
    super.dispose();
  }
}
