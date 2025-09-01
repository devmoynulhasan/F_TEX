import 'package:f_tax/fast_page/sign_up_binding.dart';
import 'package:f_tax/fast_page/sign_up_homepage.dart';
import 'package:f_tax/forget_passward/forget_passward_bindding.dart';
import 'package:f_tax/forget_passward/forget_passward_screen.dart';
import 'package:f_tax/home_page/login_binding.dart';
import 'package:f_tax/home_page/login_screen.dart';
import 'package:f_tax/splash_screen/splash_screen.dart';
import 'package:f_tax/verify_email_screen/verify_email_binding.dart';
import 'package:f_tax/verify_email_screen/verify_email_screen.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';


final List<GetPage> routes =[
  GetPage( name: AppRoutes.SPLASHSCREEN, page: ()=>  const SplashScreen()),
  GetPage( name: AppRoutes.HOMESCREEN, page: () => HomeScreen(), binding: HomeBinding()),
  GetPage( name: AppRoutes.FASTHOMEPAGE, page: () => FastHomepage(), binding: FastBinding()),
  GetPage( name: AppRoutes.VERIFYSCREEN, page: () => VerifyEmailScreen(email: '',), binding: VerifyEmailBinding()),
  GetPage( name: AppRoutes.FORGETPASSWORDSCREEN, page: () => ForgetPasswordScreen(), binding: ForgetPasswordBinding()),
];




class AppRoutes {
  AppRoutes._();
  static const String SPLASHSCREEN = "/";
  static const String HOMESCREEN = "/HomeScreen";
  static const String FASTHOMEPAGE = "/FastHomepage";
  static const String VERIFYSCREEN = "/VerifyEmailScreen";
  static const String FORGETPASSWORDSCREEN = "/ForgetPasswordScreen";


}
