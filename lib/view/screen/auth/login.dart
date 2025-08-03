import 'package:ecommercecourse/controller/auth/login_controller.dart';
import 'package:ecommercecourse/core/constant/color.dart';
import 'package:ecommercecourse/core/functions/validinput.dart';
import 'package:ecommercecourse/view/widget/auth/custombuttonauth.dart';
import 'package:ecommercecourse/view/widget/auth/customtextbodyauth.dart';
import 'package:ecommercecourse/view/widget/auth/customtextformauth.dart';
import 'package:ecommercecourse/view/widget/auth/customtexttitleauth.dart';
import 'package:ecommercecourse/view/widget/auth/logoauth.dart';
import 'package:ecommercecourse/view/widget/auth/textsignup.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    final LoginControllerImp controller = Get.put(LoginControllerImp());

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: AppColor.backgroundcolor,
        elevation: 0.0,
        title: Text(
          "login".tr,
          style: Theme.of(context)
              .textTheme
              .headlineMedium!
              .copyWith(color: AppColor.grey),
        ),
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        return Container(
          padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 30),
          child: Form(
            key: controller.formState,
            child: ListView(
              children: [
                const SizedBox(height: 20),
                CustomTextTitleAuth(text: "welcome_back".tr),
                const LogoAuth(),
                CustomTextBodyAuth(
                  text: "signup_description".tr,
                ),
                const SizedBox(height: 65),

                /// Email
                CustomTextFormAuth(
                  valid: (val) => validInput(val!, 8, 30, "email"),
                  mycontroller: controller.email,
                  hinttext: "enter_email".tr,
                  iconData: Icons.email_outlined,
                  labeltext: "email".tr,
                ),

                /// Password
                GetBuilder<LoginControllerImp>(
                  builder: (controller) => CustomTextFormAuth(
                    valid: (val) => validInput(val!, 8, 20, "Password"),
                    obscureText: controller.isShowPassword,
                    onTapIcon: controller.showPassword,
                    mycontroller: controller.password,
                    hinttext: "enter_password".tr,
                    iconData: Icons.lock_outline,
                    labeltext: "password".tr,
                  ),
                ),

                /// Forgot Password
                InkWell(
                  onTap: controller.goToForgetPassword,
                  child: Text(
                    "forgot_password".tr,
                    style: const TextStyle(color: AppColor.primaryColor),
                    textAlign: TextAlign.end,
                  ),
                ),

                /// Login Button
                CustomButtomAuth(
                  text: "login".tr,
                  onPressed: controller.login,
                ),

                const SizedBox(height: 20),

                /// Sign Up
                CustomTextSignUpOrSignIn(
                  textone: "no_account".tr,
                  texttwo: "signup".tr,
                  onTap: controller.goToSignUp,
                ),

                /// Skip
                CustomTextSignUpOrSignIn(
                  textone: "",
                  texttwo: "skip".tr,
                  onTap: controller.goToHomeScreen,
                ),
              ],
            ),
          ),
        );
      }),
    );
  }
}
