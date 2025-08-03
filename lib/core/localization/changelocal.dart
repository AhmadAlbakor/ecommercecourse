import 'package:ecommercecourse/core/constant/appthem.dart';
import 'package:ecommercecourse/core/services/services.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LocaleController extends GetxController {
  // الآن language و appTheme أصبحا Observable
  Rx<Locale> language = const Locale("en").obs;
  Rx<ThemeData> appTheme = getLightTheme().obs;

  MyServices myServices = Get.find();

  RxString currentTheme = 'system'.obs;
  RxString currentLang = 'system'.obs;

  @override
  void onInit() {
    _loadSavedSettings();
    super.onInit();
  }

  void _loadSavedSettings() {
    // اللغة
    String? savedLang = myServices.sharedPreferences.getString("lang");
    if (savedLang == null) {
      String deviceLang = Get.deviceLocale?.languageCode ?? "en";
      language.value = Locale(deviceLang);
      currentLang.value = deviceLang;
      myServices.sharedPreferences.setString("lang", deviceLang);
    } else {
      language.value = Locale(savedLang);
      currentLang.value = savedLang;
    }

    // الثيم
    String? savedTheme = myServices.sharedPreferences.getString("theme");
    if (savedTheme == null || savedTheme == 'system') {
      currentTheme.value = 'system';
      final brightness = WidgetsBinding.instance.window.platformBrightness;
      appTheme.value =
          brightness == Brightness.dark ? getDarkTheme() : getLightTheme();
    } else {
      changeTheme(savedTheme);
      return; // سيقوم changeTheme بتطبيق الخط
    }

    // ✅ تطبيق الخط المناسب مباشرة بعد تعيين الثيم واللغة
    _applyFontBasedOnLang(currentLang.value);

    // تعيين اللغة والثيم
    Get.updateLocale(language.value);
    Get.changeTheme(appTheme.value);
  }

  void changeLang(String langCode) {
    language.value = Locale(langCode);
    currentLang.value = langCode;
    myServices.sharedPreferences.setString("lang", langCode);
    Get.updateLocale(language.value);
    _applyFontBasedOnLang(langCode);
  }

  void changeTheme(String theme) {
    currentTheme.value = theme;
    myServices.sharedPreferences.setString("theme", theme);

    ThemeData baseTheme;
    if (theme == 'light') {
      baseTheme = getLightTheme();
    } else if (theme == 'dark') {
      baseTheme = getDarkTheme();
    } else if (theme == 'blue') {
      baseTheme = getBlueTheme();
    } else {
      final brightness = WidgetsBinding.instance.window.platformBrightness;
      baseTheme =
          brightness == Brightness.dark ? getDarkTheme() : getLightTheme();
    }

    String langCode = currentLang.value;
    appTheme.value = baseTheme.copyWith(
      textTheme: baseTheme.textTheme.apply(
        fontFamily: langCode == 'ar' ? 'Cairo' : 'PlayfairDisplay',
      ),
    );

    Get.changeTheme(appTheme.value);
  }

  void _applyFontBasedOnLang(String langCode) {
    ThemeData baseTheme;

    // خذ الثيم الحالي من currentTheme أو النظام
    if (currentTheme.value == 'dark') {
      baseTheme = getDarkTheme();
    } else if (currentTheme.value == 'blue') {
      baseTheme = getBlueTheme();
    } else if (currentTheme.value == 'light') {
      baseTheme = getLightTheme();
    } else {
      final brightness = WidgetsBinding.instance.window.platformBrightness;
      baseTheme =
          brightness == Brightness.dark ? getDarkTheme() : getLightTheme();
    }

    // طبق نوع الخط المناسب
    appTheme.value = baseTheme.copyWith(
      textTheme: baseTheme.textTheme.apply(
        fontFamily: langCode == 'ar' ? 'Cairo' : 'PlayfairDisplay',
      ),
    );

    Get.changeTheme(appTheme.value);
  }
}
