import 'package:f_tax/core/routes.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:f_tax/verify_email_screen/verify_email_screen.dart';

class ForgetPasswordController extends GetxController {

  var emailController = TextEditingController().obs;

  void onForgetPasswordPressed() {
    String email = emailController.value.text;
    if (email.isNotEmpty &&
        RegExp(r"^[a-zA-Z0-9._-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$").hasMatch(email)) {
      //        Get.to(() => VerifyEmailScreen(email: email,));
      Get.toNamed(AppRoutes.VERIFYSCREEN);
    } else {
      Get.snackbar(
        "Error",
        "Please enter a valid email address.",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
        duration: const Duration(seconds: 2),
      );
    }
  }
}
