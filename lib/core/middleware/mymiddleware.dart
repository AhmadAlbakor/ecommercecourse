import 'package:ecommercecourse/core/constant/routes.dart';
import 'package:ecommercecourse/core/services/services.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class MyMiddleWare extends GetMiddleware {
  @override
  int? get priority => 1;

  MyServices myServices = Get.find();

  @override
  RouteSettings? redirect(String? route) {
    final session = Supabase.instance.client.auth.currentSession;

    // إذا لم يُكمل المستخدم صفحة البداية
    if (myServices.sharedPreferences.getString("onboarding") != "1") {
      if (route != AppRoute.language) {
        return const RouteSettings(name: AppRoute.language);
      }
      return null; // لا تفعل شيئاً إذا أنت بالفعل في صفحة اللغة
    }

    // إذا يوجد جلسة دخول -> انتقل للصفحة الرئيسية
    if (session != null) {
      if (route != AppRoute.homeScreen) {
        return const RouteSettings(name: AppRoute.homeScreen);
      }
      return null; // بالفعل في الصفحة الرئيسية
    }

    // إذا لا يوجد جلسة -> انتقل لصفحة تسجيل الدخول
    if (route != AppRoute.login) {
      return const RouteSettings(name: AppRoute.login);
    }

    return null; // لا تفعل شيئاً
  }
}
