import 'package:di_splitaja/features/auth/domain/usecases/register_usecase.dart';
import 'package:di_splitaja/features/auth/domain/entities/register_entity.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class RegisterController extends GetxController {
  final RegisterUseCase registerUseCase;
  RegisterController(this.registerUseCase);

  final name = TextEditingController();
  final email = TextEditingController();
  final phone = TextEditingController();
  final password = TextEditingController();
  final confirmPassword = TextEditingController();

  var isLoading = false.obs;

  void register() async {
    if (password.text != confirmPassword.text) {
      Get.snackbar("Error", "Password tidak sama");
      return;
    }

    isLoading.value = true;

    try {
      await registerUseCase(
        RegisterEntity(
          name: name.text,
          email: email.text,
          phone: phone.text,
          password: password.text,
        ),
      );
      Get.snackbar("Success", "Registrasi berhasil");
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}
