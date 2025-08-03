import 'package:ecommercecourse/controller/auth/success_signin.dart';
import 'package:ecommercecourse/core/constant/color.dart';
import 'package:ecommercecourse/view/widget/auth/custombuttonauth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SuccessSignIn extends StatelessWidget {
  const SuccessSignIn({super.key});

  @override
  Widget build(BuildContext context) {
    SuccessSignInControllerImp controller = Get.put(
      SuccessSignInControllerImp(),
    );

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: AppColor.backgroundcolor,
        elevation: 0.0,
        title: Text(
          'success'.tr,
          style: Theme.of(context)
              .textTheme
              .headlineMedium!
              .copyWith(color: AppColor.grey),
        ),
      ),
      body: Container(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
            const Center(
              child: Icon(
                Icons.check_circle_outline,
                size: 200,
                color: AppColor.primaryColor,
              ),
            ),

            /// Congratulations
            Text(
              "congrats".tr,
              style: Theme.of(context)
                  .textTheme
                  .headlineMedium!
                  .copyWith(fontSize: 30),
            ),

            /// Successfully Signed Up
            Text("signup_success".tr),

            const Spacer(),

            /// Go to Login Button
            SizedBox(
              width: double.infinity,
              child: CustomButtomAuth(
                text: "go_to_login".tr,
                onPressed: controller.goToPageHome,
              ),
            ),

            const SizedBox(height: 80),
          ],
        ),
      ),
    );
  }
}
