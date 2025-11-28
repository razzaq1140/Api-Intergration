import 'package:get/get.dart';
import '../services/api_service.dart';
import 'package:flutter/material.dart';
import '../app_module.dart';

class AuthViewModel extends GetxController {
  final api = ApiService();
  var isLoading = false.obs;

  final usernameController = TextEditingController();
  final passwordController = TextEditingController();

  Future<void> login() async {
    try {
      isLoading.value = true;
      final token = await api.login(usernameController.text.trim(), passwordController.text.trim());
      if (token != null) {
        // navigate to home
        Get.offAllNamed(AppRoutes.home);
      }
    } catch (e) {
      Get.snackbar('Login error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}
