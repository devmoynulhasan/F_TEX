import 'package:f_tax/core/routes.dart';
import 'package:f_tax/fast_page/sign_up_homepage.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';

class HomeController extends GetxController {

  var email = ''.obs;
  var password = ''.obs;
  var isRememberMeChecked = true.obs;

  // Form validation method
  String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter an email';
    } else if (!RegExp(r'\S+@\S+\.\S+').hasMatch(value)) {
      return 'Please enter a valid email address';
    }
    return null;
  }

  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter a password';
    } else if (value.length < 6) {
      return 'Password must be at least 6 characters';
    }
    return null;
  }

  void login(BuildContext context) {
    if (email.isNotEmpty && password.isNotEmpty) {
      Get.toNamed(AppRoutes.FASTHOMEPAGE);
    } else {
      Get.snackbar(
        'Error',
        'Email and password cannot be empty',
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.red.withOpacity(0.8),
        colorText: Colors.white,
        duration: Duration(seconds: 2),
      );
    }
  }


  // Toggle Remember Me
  void toggleRememberMe(bool? value) {
    isRememberMeChecked.value = value ?? true;
  }
}
