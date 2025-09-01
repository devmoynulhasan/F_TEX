import 'package:f_tax/core/routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Color(0xFFF5E6F3)),
        useMaterial3: true,
      ),
      getPages: routes,
      initialRoute: AppRoutes.SPLASHSCREEN,
    );
  }
}