import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../../app_repositories/firebase/fcm_repository.dart';
import '../../../app_repositories/network/auth_repository.dart';
import 'package:task_app_petals/app/app_routes/app_routes/app_routes.dart';

class LoginController extends GetxController {
  final AuthRepository _authRepository = AuthRepository();
  
  final usernameController = TextEditingController(); 
  final passwordController = TextEditingController();
  
  final isLoading = false.obs;
  final isPasswordVisible = false.obs;

  void togglePasswordVisibility() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }

  Future<void> login() async {
    if (usernameController.text.isEmpty || passwordController.text.isEmpty) {
      Get.snackbar('Error', 'Please enter username and password', 
          snackPosition: SnackPosition.BOTTOM);
      return;
    }

    try {
      isLoading.value = true;
      await _authRepository.login(
        usernameController.text.trim(),
        passwordController.text.trim(),
      );
      
      // Trigger Welcome Push Notification
      try {
        Get.find<FCMRepository>().showLocalNotification(
          'Login Successful! 🎉', 
          'Welcome back, ${usernameController.text.trim()}!'
        );
      } catch (e) {
        debugPrint('Notification failed: $e');
      }

      Get.offAllNamed(AppRoutes.home);
    } on FirebaseAuthException catch (e) {
      Get.snackbar('Login Failed', e.message ?? 'Authentication error', 
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.redAccent,
          colorText: Colors.white);
    } catch (e) {
      Get.snackbar('Login Failed', e.toString(), 
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.redAccent,
          colorText: Colors.white);
    } finally {
      isLoading.value = false;
    }
  }

  void goToRegister() {
    Get.toNamed(AppRoutes.register);
  }

  @override
  void onClose() {
    usernameController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
