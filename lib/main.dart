//file main 
import 'package:ecommercecourse/controller/download/downloads_controller.dart';
import 'package:ecommercecourse/controller/drawer/drawer_header_controller.dart';
import 'package:ecommercecourse/core/controllrt_database_supabase/auth_controllrtdart.dart';
import 'package:ecommercecourse/core/functions/request_storage_permission.dart';
import 'package:ecommercecourse/core/localization/changelocal.dart';
import 'package:ecommercecourse/core/localization/translation.dart';
import 'package:ecommercecourse/core/services/services.dart';
import 'package:ecommercecourse/routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initialServices();
  await Supabase.initialize(
    url: 'https://xwpndzsrsnjmrlbaamjk.supabase.co', // من لوحة supabase
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Inh3cG5kenNyc25qbXJsYmFhbWprIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NDYzOTEzNzgsImV4cCI6MjA2MTk2NzM3OH0.8YxuxO_r6vj5MpvjBAKpPaZ-1F3UmturtcGHQ7IWf9E', // من settings > api
  );
  Get.put(AuthControllerSupabase());
  Get.put(DrawerHeaderController());
  Get.put(LocaleController());
    Get.put(DownloadsController());

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    requestStoragePermission();
    final controller = Get.find<LocaleController>();
    return Obx(() {
      return GetMaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Ecommerce App',
        translations: MyTranslation(),
        locale: controller.language.value,
        theme: controller.appTheme.value,
        getPages: routes,
      );
    });
  }
}
