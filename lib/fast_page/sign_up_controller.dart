import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../config/app_colors.dart';
import '../../core/routes.dart';

class FastController extends GetxController {
  // Keys & Controllers
  final formKey = GlobalKey<FormState>();

  final nameCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final phoneCtrl = TextEditingController();
  final passCtrl = TextEditingController();
  final confirmCtrl = TextEditingController();

  // Simple validators
  String? validateName(String? v) {
    if (v == null || v.trim().isEmpty) return 'Please enter a Name';
    if (v.trim().length < 2) return 'Name is too short';
    return null;
  }

  String? validateEmail(String? v) {
    if (v == null || v.trim().isEmpty) return 'Please enter an email';
    final ok = RegExp(r'^\S+@\S+\.\S+$').hasMatch(v.trim());
    if (!ok) return 'Please enter a valid email address';
    return null;
  }

  String? validatePhone(String? v) {
    if (v == null || v.trim().isEmpty) return 'Please enter a Mobile Number';
    final digits = v.replaceAll(RegExp(r'\D'), '');
    if (digits.length < 9) return 'Number must be at least 9 digits';
    return null;
  }

  String? validatePassword(String? v) {
    if (v == null || v.isEmpty) return 'Please enter a password';
    if (v.length < 6) return 'Password must be at least 6 characters';
    return null;
  }

  String? validateConfirm(String? v) {
    if (v == null || v.isEmpty) return 'Please confirm your password';
    if (v != passCtrl.text) return 'Passwords do not match';
    return null;
  }

  // Single snackbar helper
  void showSnack(String title, String message) {
    Get.snackbar(
      title,
      message,
      snackPosition: SnackPosition.TOP,
      backgroundColor: AppColors.bgColor.withOpacity(0.9),
      colorText: Colors.white,
      margin: const EdgeInsets.all(12),
      borderRadius: 12,
      duration: const Duration(seconds: 2),
    );
  }

  // Only show first error as snackbar
  bool validateAndShowFirstError() {
    // Check all fields and collect first error
    String? firstError;
    String? fieldName;

    final nameErr = validateName(nameCtrl.text);
    if (nameErr != null && firstError == null) {
      firstError = nameErr;
      fieldName = 'Name';
    }

    final emailErr = validateEmail(emailCtrl.text);
    if (emailErr != null && firstError == null) {
      firstError = emailErr;
      fieldName = 'Email';
    }

    final phoneErr = validatePhone(phoneCtrl.text);
    if (phoneErr != null && firstError == null) {
      firstError = phoneErr;
      fieldName = 'Number';
    }

    final passErr = validatePassword(passCtrl.text);
    if (passErr != null && firstError == null) {
      firstError = passErr;
      fieldName = 'Password';
    }

    final confirmErr = validateConfirm(confirmCtrl.text);
    if (confirmErr != null && firstError == null) {
      firstError = confirmErr;
      fieldName = 'Confirm Password';
    }

    if (firstError != null && fieldName != null) {
      showSnack(fieldName, firstError);
      return false;
    }
    return true;
  }

  void submit() {
    // First, run form validators (inline)
    final valid = formKey.currentState?.validate() ?? false;

    // If form validation passes, check for any remaining errors
    if (valid) {
      showSnack('Success', 'Signup data looks good!');
      Get.toNamed(AppRoutes.VERIFYSCREEN);
    } else {
      // Show only first error as snackbar
      validateAndShowFirstError();
    }
  }

  @override
  void onClose() {
    nameCtrl.dispose();
    emailCtrl.dispose();
    phoneCtrl.dispose();
    passCtrl.dispose();
    confirmCtrl.dispose();
    super.onClose();
  }
}