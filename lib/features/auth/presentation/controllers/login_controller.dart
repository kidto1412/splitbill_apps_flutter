import 'package:get/get.dart';
import 'package:flutter/material.dart';
import '../../domain/usecases/login_usecase.dart';
import '../../domain/entities/login_entity.dart';

class LoginController extends GetxController {
  final LoginUseCase loginUseCase;
  LoginController(this.loginUseCase);

  final emailOrPhone = TextEditingController();
  final password = TextEditingController();
  var showPassword = false.obs;

  void toggleShowPassword() {
    showPassword.value = !showPassword.value;
  }

  void login() async {
    try {
      await loginUseCase(
        LoginEntity(emailOrPhone: emailOrPhone.text, password: password.text),
      );
      Get.toNamed('/dashboard');
      Get.snackbar('Sukses', 'Login berhasil');
    } catch (e) {
      Get.snackbar('Error', e.toString());
    }
  }

  void onForgotPassword() {
    // TODO: Navigasi ke halaman lupa password
    Get.snackbar('Info', 'Fitur lupa password belum tersedia');
  }

  void onRegister() {
    // TODO: Navigasi ke halaman register
    Get.toNamed('/register');
  }
}
