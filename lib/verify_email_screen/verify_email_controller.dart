import 'package:get/get.dart';

class VerifyEmailController extends GetxController {
  final int otpLength = 4;
  final code = ''.obs;

  // computed property: verify button visible when OTP complete
  bool get isOtpComplete => code.value.length == otpLength;

  void onChanged(String value) {
    code.value = value;
  }

  void submit() {
    if (!isOtpComplete) {
      Get.snackbar('Invalid OTP', 'Please enter the $otpLength-digit code');
      return;
    }
    // TODO: verify OTP by API
    Get.toNamed('/fast-confirm', arguments: {'otp': code.value});
  }
}
