import 'package:ecommercecourse/controller/download/downloads_controller.dart';
import 'package:ecommercecourse/controller/model/model_controller.dart';
import 'package:ecommercecourse/core/localization/changelocal.dart';
import 'package:ecommercecourse/view/screen/manage_favorites_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SettingsPage extends StatelessWidget {
  final LocaleController controller = Get.find();
  final downloadsController = Get.find<DownloadsController>();
  final modelController = Get.find<ModelController>();

  SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("settings".tr)),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          // 🌐 اللغة
          _SectionTitle(icon: Icons.language, title: "language".tr),
          Obx(
            () => Column(
              children: [
                RadioListTile(
                  title: Text("arabic".tr),
                  value: 'ar',
                  groupValue: controller.currentLang.value,
                  onChanged: (val) => controller.changeLang(val!),
                ),
                RadioListTile(
                  title: Text("english".tr),
                  value: 'en',
                  groupValue: controller.currentLang.value,
                  onChanged: (val) => controller.changeLang(val!),
                ),
              ],
            ),
          ),

          const Divider(),

          // 🎨 الثيم
          _SectionTitle(icon: Icons.color_lens_outlined, title: "theme".tr),
          Obx(
            () => Column(
              children: [
                RadioListTile(
                  title: Text("System".tr),
                  value: 'system',
                  groupValue: controller.currentTheme.value,
                  onChanged: (val) => controller.changeTheme(val!),
                ),
                RadioListTile(
                  title: Text("light".tr),
                  value: 'light',
                  groupValue: controller.currentTheme.value,
                  onChanged: (val) => controller.changeTheme(val!),
                ),
                RadioListTile(
                  title: Text("dark".tr),
                  value: 'dark',
                  groupValue: controller.currentTheme.value,
                  onChanged: (val) => controller.changeTheme(val!),
                ),
                RadioListTile(
                  title: Text("blue".tr),
                  value: 'blue',
                  groupValue: controller.currentTheme.value,
                  onChanged: (val) => controller.changeTheme(val!),
                ),
              ],
            ),
          ),

          const Divider(),

          // 📦 إدارة الملفات
          _SectionTitle(icon: Icons.folder, title: "file_management".tr),
          ListTile(
            title: Text("change_download_folder".tr),
            subtitle: Obx(() => Text(downloadsController.downloadsPath.value)),
            onTap: () {
              downloadsController.setDownloadDirectory();
            },
          ),
          ListTile(
            title: Text("delete_all_models".tr),
            onTap: () {
              // تنفيذ حذف المجسمات هنا
            },
          ),

          const Divider(),

          // ❤️ المفضلة
          _SectionTitle(icon: Icons.favorite, title: "favorites".tr),
          ListTile(
            title: Text("manage_favorites".tr),
            onTap: () async {
                final result = await Get.to(() => FavoriteManagerPage());

  // إن تم حذف شيء من المفضلة أو التغيير في العرض
  if (result == 'refresh_all') {
    modelController.onTitleChanged.value = true;
    modelController.fetchModels();
  }else{
  modelController.fetchFavoriteModels(Supabase.instance.client.auth.currentUser!.id);

  }
            },
          ),

          const Divider(),

          // 📞 المساعدة
          _SectionTitle(icon: Icons.help_outline, title: "help".tr),
          ListTile(
            title: Text("contact_us".tr),
            onTap: () {
              // تواصل معنا
            },
          ),
          ListTile(
            title: Text("privacy_policy".tr),
            onTap: () {
              // سياسة الخصوصية
            },
          ),

          const Divider(),

          // ℹ️ حول التطبيق
          _SectionTitle(icon: Icons.info_outline, title: "about_app".tr),
          ListTile(title: Text("version".tr)),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final IconData icon;
  final String title;

  const _SectionTitle({required this.icon, required this.title});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 22),
        const SizedBox(width: 8),
        Text(
          title,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}
