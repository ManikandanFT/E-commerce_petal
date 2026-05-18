import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:task_app_petals/app/app_repositories/network/auth_repository.dart';
import 'package:task_app_petals/app/app_routes/app_routes/app_routes.dart';

class ProfileController extends GetxController {
  final isDarkMode = false.obs;
  final AuthRepository _authRepository = AuthRepository();

  void toggleTheme() {
    isDarkMode.value = !isDarkMode.value;
    Get.changeThemeMode(isDarkMode.value ? ThemeMode.dark : ThemeMode.light);
  }

  void logout() async {
    await _authRepository.logout();
    Get.offAllNamed(AppRoutes.login);
  }
}
