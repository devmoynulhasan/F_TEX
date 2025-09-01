import 'package:f_tax/verify_email_screen/verify_email_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:f_tax/config/imagesUrl.dart';

class VerifyEmailScreen extends GetView<VerifyEmailController> {
  const VerifyEmailScreen({super.key, required String email});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter, end: Alignment.bottomCenter,
            colors: [Color(0xFFDBE8E1), Color(0xFFFFFFFF)],
          ),
        ),
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: Get.height * 0.06),
              SizedBox(
                height: Get.height * 0.26,
                width: double.infinity,
                child: Image.asset(
                  ImagesLink.verify_image,
                  fit: BoxFit.contain,
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  children: [
                    const Text(
                      'Verify your email',
                      style: TextStyle(fontSize: 30, fontWeight: FontWeight.w500),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Please enter the verification code we sent to your email address.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.black87, height: 1.4),
                    ),
                    const SizedBox(height: 32),

                    // Inline OTP PIN fields
                    _otpFields(controller),

                    const SizedBox(height: 24),
                    Obx(() => SizedBox(
                      width: double.infinity,
                      height: 56,
                      child: ElevatedButton(
                        onPressed: controller.isOtpComplete
                            ? () => controller.submit()
                            : null,
                        child: const Text('Verify'),
                      ),
                    )),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  /// OTP box fields
  Widget _otpFields(VerifyEmailController controller) {
    final length = controller.otpLength;
    final boxSize = 52.0;

    final textControllers =
    List.generate(length, (_) => TextEditingController());
    final focusNodes = List.generate(length, (_) => FocusNode());

    String collect() => textControllers.map((c) => c.text).join();

    void onChange(int i, String v) {
      if (v.length > 1) {
        v = v.substring(v.length - 1);
        textControllers[i].text = v;
        textControllers[i].selection =
            TextSelection.collapsed(offset: v.length);
      }
      if (v.isNotEmpty && i < length - 1) {
        focusNodes[i + 1].requestFocus();
      }
      final code = collect();
      controller.onChanged(code);
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(length, (i) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6),
          child: SizedBox(
            width: boxSize,
            height: boxSize,
            child: TextField(
              controller: textControllers[i],
              focusNode: focusNodes[i],
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              keyboardType: TextInputType.number,
              maxLength: 1,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(1),
              ],
              decoration: InputDecoration(
                counterText: '',
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(width: 2, color: Colors.blue),
                ),
              ),
              onChanged: (v) => onChange(i, v),
            ),
          ),
        );
      }),
    );
  }
}
