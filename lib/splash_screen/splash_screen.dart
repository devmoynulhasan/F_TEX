
import 'package:f_tax/config/app_colors.dart';
import 'package:f_tax/config/imagesUrl.dart';
import 'package:f_tax/core/routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';


class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  final storage = GetStorage();

  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 3), () {
      final token = storage.read('token');
      if (token != null) {
        Get.offAllNamed(AppRoutes.HOMESCREEN);
      } else {
        Get.offAllNamed(AppRoutes.HOMESCREEN);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgColor,
      body: Center(
        child: Image.asset(ImagesLink.logo),
      ),
    );
  }
}

 