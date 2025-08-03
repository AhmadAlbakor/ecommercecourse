

import 'package:ecommercecourse/core/constant/routes.dart';
import 'package:ecommercecourse/core/middleware/mymiddleware.dart';
import 'package:ecommercecourse/view/screen/auth/login.dart';
import 'package:ecommercecourse/view/screen/auth/signup.dart';
import 'package:ecommercecourse/view/screen/auth/success_signin.dart';
import 'package:ecommercecourse/view/screen/auth/success_signup.dart';
import 'package:ecommercecourse/view/screen/language.dart';
import 'package:ecommercecourse/view/screen/manage_favorites_page.dart';
import 'package:ecommercecourse/view/screen/model/download_page.dart';
import 'package:ecommercecourse/view/screen/model/main_3d_store_page.dart';
import 'package:ecommercecourse/view/screen/onboarding.dart';
import 'package:ecommercecourse/view/screen/settings_page.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';





List<GetPage<dynamic>> routes = [

  GetPage(name: "/" ,page:  () => const Language(),middlewares: [MyMiddleWare()]),
  GetPage(name: AppRoute.login ,page:  () => const Login()),
  GetPage(name: AppRoute.signUp ,page:  () => const SignUp()),
  GetPage(name: AppRoute.successSignup ,page:  () => const SuccessSignup()),
  GetPage(name: AppRoute.successSignIn ,page:  () => const SuccessSignIn()),
  //onBoarding
  GetPage(name: AppRoute.onBoarding ,page:  () => const OnBoarding()),
  GetPage(name: AppRoute.homeScreen ,page:  () => Main3DStorePage()),
  GetPage(name: AppRoute.settingsPage ,page:  () => SettingsPage()),
  GetPage(name: AppRoute.downloadsPage ,page:  () => DownloadsPage()),
  GetPage(name: AppRoute.favoriteManagerPage ,page:  () => FavoriteManagerPage()),
  

];
