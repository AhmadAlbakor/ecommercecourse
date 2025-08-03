import 'package:ecommercecourse/controller/auth/signup_controller.dart';
import 'package:ecommercecourse/core/constant/color.dart';
import 'package:ecommercecourse/core/functions/validinput.dart';
import 'package:ecommercecourse/view/widget/auth/custombuttonauth.dart';
import 'package:ecommercecourse/view/widget/auth/customtextbodyauth.dart';
import 'package:ecommercecourse/view/widget/auth/customtextformauth.dart';
import 'package:ecommercecourse/view/widget/auth/customtexttitleauth.dart';
import 'package:ecommercecourse/view/widget/auth/textsignup.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SignUp extends StatelessWidget {
  const SignUp({super.key});

  @override
  Widget build(BuildContext context) {
    final SignUpControllerImp controller = Get.put(SignUpControllerImp());

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: AppColor.backgroundcolor,
        elevation: 0.0,
        title: Text(
          "signup".tr,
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
                CustomTextTitleAuth(text: "welcome".tr),
                CustomTextBodyAuth(
                  text: "signup_instruction".tr,
                ),
                const SizedBox(height: 65),

                /// Username
                CustomTextFormAuth(
                  valid: (val) => validInput(val!, 4, 20, "username"),
                  mycontroller: controller.username,
                  hinttext: "enter_username".tr,
                  iconData: Icons.person_outline,
                  labeltext: "username".tr,
                ),

                /// Email
                CustomTextFormAuth(
                  valid: (val) => validInput(val!, 8, 50, "email"),
                  mycontroller: controller.email,
                  hinttext: "enter_email".tr,
                  iconData: Icons.email_outlined,
                  labeltext: "email".tr,
                ),

                /// Password
                GetBuilder<SignUpControllerImp>(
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

                const SizedBox(height: 20),

                /// Sign Up Button
                CustomButtomAuth(
                  text: "signup".tr,
                  onPressed: controller.signUp,
                ),

                const SizedBox(height: 20),

                /// Go to Sign In
                CustomTextSignUpOrSignIn(
                  textone: "have_account".tr,
                  texttwo: "signin".tr,
                  onTap: controller.goToSignIn,
                ),
              ],
            ),
          ),
        );
      }),
    );
  }
}
