//file auth_controllrtdart
import 'package:ecommercecourse/controller/drawer/drawer_header_controller.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter/material.dart';

class AuthControllerSupabase extends GetxController {
  final SupabaseClient _supabase = Supabase.instance.client;

  final RxBool isLoading = false.obs;

  void _showLoading([bool show = true]) => isLoading.value = show;

  void _showSnackbar(String title, String message, {bool isError = false}) {
    Get.snackbar(
      title,
      message,
      backgroundColor: isError ? Colors.red[100] : Colors.green[100],
      colorText: Colors.black,
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  /// تسجيل الدخول
  Future<bool> login(String email, String password) async {
    _showLoading();
    try {
      final response = await _supabase.auth.signInWithPassword(
        email: email,
        password: password,
      );
      if (response.user != null) {
        Get.find<DrawerHeaderController>().fetchUserData();
      }

      return true;
    } on AuthException catch (e) {
      _showSnackbar('خطأ', e.message, isError: true);
      return false;
    } catch (e) {
      _showSnackbar('خطأ غير متوقع', e.toString(), isError: true);
      return false;
    } finally {
      _showLoading(false);
    }
  }

  /// إنشاء حساب جديد
  Future<bool> signUp(String email, String password, String username) async {
    _showLoading();
    try {
      final response = await _supabase.auth.signUp(
        email: email,
        password: password,
      );

      if (response.user != null) {
        await _supabase.from('profiles').insert({
          'id': response.user!.id,
          'username': username,
          'created_at': DateTime.now().toIso8601String(),
          'email': email,
          // لا تحفظ كلمة السر
        });
      }

      _showSnackbar('تم بنجاح', 'تم إنشاء الحساب. تحقق من بريدك الإلكتروني');
      return true;
    } on AuthException catch (e) {
      _showSnackbar('خطأ', e.message, isError: true);
      return false;
    } catch (e) {
      _showSnackbar('خطأ غير متوقع', e.toString(), isError: true);
      return false;
    } finally {
      _showLoading(false);
    }
  }

  /// التحقق من تفعيل البريد الإلكتروني
  Future<bool> checkEmailVerification() async {
    _showLoading();
    try {
      final response = await _supabase.auth.getUser();

      if (response.user == null) {
        _showSnackbar(
          'خطأ',
          'لم يتم العثور على المستخدم. تأكد من تسجيل الدخول.',
          isError: true,
        );
        return false;
      }

      if (response.user!.emailConfirmedAt != null) {
        _showSnackbar('تم التحقق', 'تم تفعيل بريدك الإلكتروني بنجاح');
        return true;
      } else {
        _showSnackbar(
          'لم يتم التحقق',
          'يرجى تفعيل بريدك الإلكتروني من الرسالة التي وصلتك.',
          isError: true,
        );
        return false;
      }
    } catch (e) {
      _showSnackbar('خطأ', 'حدث خطأ أثناء التحقق من البريد.', isError: true);
      return false;
    } finally {
      _showLoading(false);
    }
  }

  /// تسجيل الخروج
  Future<void> logout() async {
    _showLoading();
    try {
      await _supabase.auth.signOut();
      Get.find<DrawerHeaderController>().logout(); // ← ضروري لتحديث Obx
    } catch (e) {
      _showSnackbar('خطأ', 'حدث خطأ أثناء تسجيل الخروج', isError: true);
    } finally {
      _showLoading(false);
    }
  }

  /// إرسال رابط إعادة تعيين كلمة المرور
  Future<void> resetPassword(String email) async {
    _showLoading();
    try {
      await _supabase.auth.resetPasswordForEmail(email);
      _showSnackbar(
        'تم الإرسال',
        'تم إرسال رابط إعادة تعيين كلمة المرور إلى بريدك.',
      );
    } on AuthException catch (e) {
      _showSnackbar('خطأ', e.message, isError: true);
    } catch (e) {
      _showSnackbar('خطأ', e.toString(), isError: true);
    } finally {
      _showLoading(false);
    }
  }

  /// تحديث كلمة المرور
  Future<void> updatePassword(String newPassword) async {
    _showLoading();
    try {
      await _supabase.auth.updateUser(UserAttributes(password: newPassword));
      _showSnackbar('تم', 'تم تحديث كلمة المرور بنجاح');
    } on AuthException catch (e) {
      _showSnackbar('خطأ', e.message, isError: true);
    } catch (e) {
      _showSnackbar('خطأ غير متوقع', e.toString(), isError: true);
    } finally {
      _showLoading(false);
    }
  }

  /// المستخدم الحالي
  User? get currentUser => _supabase.auth.currentUser;

  /// هل المستخدم مسجل الدخول؟
  bool get isLoggedIn => currentUser != null;
}
