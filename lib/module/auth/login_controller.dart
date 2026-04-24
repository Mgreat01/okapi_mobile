import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:okapi_zando/module/auth/Login_state.dart';
import '../../../core/services/auth/auth_service.dart';
import '../../../core/models/user_model.dart';
import 'package:image_picker/image_picker.dart';

import '../../di/services/storage_service.dart';

class LoginController extends GetxController {
  final AuthService authService = Get.find<AuthService>();
  final StorageService _storage = StorageService();
  final state = LoginState();

  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final phoneController = TextEditingController();
  final addressController = TextEditingController();

  final ImagePicker _picker = ImagePicker();

  void toggleAuthMode() => state.isRegisterMode.value = !state.isRegisterMode.value;
  void togglePasswordVisibility() => state.isPasswordVisible.value = !state.isPasswordVisible.value;

  Future<void> pickImage() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      state.selectedImagePath.value = image.path;
    }
  }

  Future<void> handleAuth() async {
    final email = emailController.text.trim();
    final password = passwordController.text.trim();

    if (email.isEmpty || password.isEmpty) {
      _showError("Veuillez remplir les champs obligatoires");
      return;
    }

    bool emailValid = RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+").hasMatch(email);
    if (!emailValid) {
      _showError("Veuillez entrer une adresse email valide");
      return;
    }

    if (state.isRegisterMode.value) {
      final phone = phoneController.text.trim();
      bool phoneValid = RegExp(r"^(?:\+243|0)[89][0-9]{8}$").hasMatch(phone);
      if (!phoneValid) {
        _showError("Numéro de téléphone invalide");
        return;
      }
    }

    state.isLoading.value = true;
    try {
      UserModel? user;
      if (state.isRegisterMode.value) {
        final newUser = UserModel(
          name: "${firstNameController.text} ${lastNameController.text}",
          email: email,
          phone: phoneController.text,
          address: addressController.text,
          avatar: state.selectedImagePath.value,
        );
        user = await authService.register(newUser, password);
      } else {
        user = await authService.login(email, password);
      }

      if (user != null && user.token != null) {
        Get.offAllNamed('/profil');
      }
    } finally {
      state.isLoading.value = false;
    }
  }

  Future<void> logout() async {
    await _storage.clearAuthData();
    Get.offAllNamed('/login');
  }

  void _showError(String msg) {
    Get.rawSnackbar(
      message: msg,
      backgroundColor: Colors.redAccent,
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(15),
      borderRadius: 10,
      duration: const Duration(seconds: 3),
    );
  }
}