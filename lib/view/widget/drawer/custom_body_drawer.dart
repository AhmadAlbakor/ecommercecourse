import 'package:ecommercecourse/controller/drawer/drawer_body_controller.dart';
import 'package:ecommercecourse/controller/drawer/drawer_header_controller.dart';
import 'package:ecommercecourse/controller/model/model_controller.dart';
import 'package:ecommercecourse/view/widget/drawer/custom_drawer_header.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomBodyDrawer extends StatelessWidget {
  final DrawerHeaderController userController = Get.put(
    DrawerHeaderController(),
  );
  final DrawerBodyController drawerBodyController = Get.put(
    DrawerBodyController(),
  );
  final ModelController controller = Get.put(ModelController());

  CustomBodyDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          CustomDrawerHeader(),

          ListTile(
            leading: const Icon(Icons.update),
            title: Text('latest_updates'.tr),
            onTap: () {
              Navigator.pop(context);
              drawerBodyController.goToLatestUpdates();
            },
          ),
          ListTile(
            leading: const Icon(Icons.favorite),
            title: Text('favorites'.tr),
            onTap: () {
              Navigator.pop(context);
              drawerBodyController.goToListFavorites();
            },
          ),
          ListTile(
            leading: const Icon(Icons.article),
            title: Text('news'.tr),
            onTap: () {
              Navigator.pop(context);
            },
          ),
          ListTile(
            leading: const Icon(Icons.download),
            title: Text('downloads'.tr),
            onTap: () {
              Navigator.pop(context);
              drawerBodyController.goToDownloadPage();
            },
          ),
          ListTile(
            leading: const Icon(Icons.settings),
            title: Text('settings'.tr),
            onTap: () {
              Navigator.pop(context);
              drawerBodyController.goToSettingPage();
            },
          ),
        ],
      ),
    );
  }
}
