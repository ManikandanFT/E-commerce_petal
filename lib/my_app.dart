import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'app/app_routes/app_pages/app_pages.dart';
import 'app/app_utils/app_strings/app_strings.dart';
import 'app/app_utils/app_theme/app_theme.dart';

class MyApp extends StatelessWidget {
  final String initialRoute;
  const MyApp({super.key, required this.initialRoute});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: AppStrings.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system, // Will be toggled via ProfileController
      initialRoute: initialRoute,
      getPages: AppPages.routes,
    );
  }
}
