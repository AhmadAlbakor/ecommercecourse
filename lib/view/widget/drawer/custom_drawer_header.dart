import 'package:ecommercecourse/controller/drawer/drawer_header_controller.dart';
import 'package:ecommercecourse/core/constant/routes.dart';
import 'package:ecommercecourse/core/controllrt_database_supabase/auth_controllrtdart.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomDrawerHeader extends StatelessWidget {
  final userController = Get.find<DrawerHeaderController>();
  final authControllerSupabase = Get.find<AuthControllerSupabase>();

  CustomDrawerHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final profile = userController.profile.value;
      final bool isLoggedIn = profile != null;

      return Column(
        children: [
          GestureDetector(
            onTap: () {
              userController.showAuthButton.toggle();
            },
            child: UserAccountsDrawerHeader(
              accountName: Text(
                isLoggedIn ? profile.username : 'welcome'.tr,
                style: const TextStyle(fontSize: 16),
              ),
              accountEmail: Text(
                isLoggedIn ? profile.email : 'login_to_continue'.tr,
                style: const TextStyle(fontSize: 14),
              ),
              currentAccountPicture: CircleAvatar(
                backgroundColor: Colors.grey[200],
                child: ClipOval(
                  child: Image.asset(
                    'assets/images/avatar.png',
                    fit: BoxFit.cover,
                    width: 80,
                    height: 80,
                  ),
                ),
              ),
              decoration: const BoxDecoration(color: Colors.blue),
            ),
          ),

          Obx(
            () => AnimatedCrossFade(
              duration: const Duration(milliseconds: 300),
              crossFadeState: userController.showAuthButton.value
                  ? CrossFadeState.showFirst
                  : CrossFadeState.showSecond,
              firstChild: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      if (isLoggedIn) {
                        authControllerSupabase.logout();
                      } else {
                        Get.toNamed(AppRoute.login);
                      }
                      userController.showAuthButton.value = false;
                    },
                    icon: Icon(
                      isLoggedIn ? Icons.logout : Icons.login,
                      size: 20,
                    ),
                    label: Text(isLoggedIn ? 'logout'.tr : 'login'.tr),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black54,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ),
              ),
              secondChild: const SizedBox.shrink(),
            ),
          ),
        ],
      );
    });
  }
}
