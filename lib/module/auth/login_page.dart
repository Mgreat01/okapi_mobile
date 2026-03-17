import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:okapi_zando/module/auth/login_controller.dart';
class LoginPage extends GetView<LoginController> {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100], // Fond légèrement grisé comme sur la capture
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: TextButton.icon(
          onPressed: () => Get.back(),
          icon: const Icon(Icons.arrow_back, color: Colors.black54),
          label: const Text("Retour", style: TextStyle(color: Colors.black54)),
        ),
        leadingWidth: 100,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.shopping_cart_outlined, size: 40, color: Color(0xFF0097B2)),
                SizedBox(width: 8),
                Text(
                  "KAPI ZANDO",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF0097B2),
                    letterSpacing: 1.2,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 30),

            // Toggle Connexion / Inscription
            Container(
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(12),
              ),
              padding: const EdgeInsets.all(4),
              child: Obx(() => Row(
                children: [
                  _buildToggleTab("Connexion", !controller.state.isRegisterMode.value),
                  _buildToggleTab("Inscription", controller.state.isRegisterMode.value),
                ],
              )),
            ),
            const SizedBox(height: 25),

            // Carte du Formulaire
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  )
                ],
              ),
              child: Obx(() => Column(
                children: [
                  if (controller.state.isRegisterMode.value) ...[
                    const Text("Créer un compte",
                        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF0097B2))),
                    const SizedBox(height: 20),
                    _buildAvatarPicker(),
                    const SizedBox(height: 20),
                    Row(
                      children: [
                        Expanded(child: _buildTextField(controller.firstNameController, "Prénom", Icons.person_outline)),
                        const SizedBox(width: 10),
                        Expanded(child: _buildTextField(controller.lastNameController, "Nom", Icons.person_outline)),
                      ],
                    ),
                  ],
                  _buildTextField(controller.emailController, "Email ou NIF", Icons.email_outlined),
                  if (controller.state.isRegisterMode.value) ...[
                    _buildTextField(controller.phoneController, "Téléphone", Icons.phone_outlined, hint: "+243 XXX XXX XXX"),
                    _buildDatePicker(),
                    _buildTextField(controller.addressController, "Adresse", Icons.location_city_outlined, hint: "Kinshasa, Gombe"),
                  ],
                  _buildPasswordField(),
                  if (!controller.state.isRegisterMode.value)
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: () {},
                        child: const Text("Mot de passe oublié ?", style: TextStyle(color: Color(0xFF0097B2))),
                      ),
                    ),
                  const SizedBox(height: 10),
                  _buildRememberMeOrTerms(),
                  const SizedBox(height: 20),
                  _buildMainButton(),
                  const SizedBox(height: 20),
                  const Row(
                    children: [
                      Expanded(child: Divider()),
                      Padding(padding: EdgeInsets.symmetric(horizontal: 10), child: Text("OU")),
                      Expanded(child: Divider()),
                    ],
                  ),
                  const SizedBox(height: 20),
                  _buildGoogleButton(),
                ],
              )),
            ),
            const SizedBox(height: 20),
            _buildBottomLink(),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  // --- WIDGETS DE COMPOSANTS ---

  Widget _buildToggleTab(String label, bool isSelected) {
    return Expanded(
      child: GestureDetector(
        onTap: () => controller.toggleAuthMode(),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isSelected ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                color: isSelected ? const Color(0xFF0097B2) : Colors.black54,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(TextEditingController ctrl, String label, IconData icon, {String? hint}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.w500)),
        const SizedBox(height: 8),
        TextField(
          controller: ctrl,
          decoration: InputDecoration(
            prefixIcon: Icon(icon, size: 20),
            hintText: hint ?? label,
            filled: true,
            fillColor: Colors.grey[100],
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
          ),
        ),
        const SizedBox(height: 15),
      ],
    );
  }

  Widget _buildAvatarPicker() {
    return GestureDetector(
      onTap: () => controller.pickImage(),
      child: Column(
        children: [
          Obx(() => Stack(
            children: [
              Container(
                height: 90,
                width: 90,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.grey[200],
                  border: Border.all(color: const Color(0xFF0097B2), width: 2),
                  image: controller.state.selectedImagePath.value.isNotEmpty
                      ? DecorationImage(
                    image: FileImage(File(controller.state.selectedImagePath.value)),
                    fit: BoxFit.cover,
                  )
                      : null,
                ),
                child: controller.state.selectedImagePath.value.isEmpty
                    ? const Icon(Icons.camera_alt_outlined, color: Color(0xFF0097B2), size: 35)
                    : null,
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: const BoxDecoration(color: Color(0xFF0097B2), shape: BoxShape.circle),
                  child: const Icon(Icons.edit, color: Colors.white, size: 15),
                ),
              )
            ],
          )),
          const SizedBox(height: 8),
          const Text("Photo de profil", style: TextStyle(color: Colors.grey, fontSize: 12)),
        ],
      ),
    );
  }

  Widget _buildDatePicker() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("Date de naissance", style: TextStyle(fontWeight: FontWeight.w500)),
        const SizedBox(height: 8),
        TextField(
          readOnly: true,
          decoration: InputDecoration(
            hintText: "jj / mm / aaaa",
            suffixIcon: const Icon(Icons.calendar_today_outlined),
            filled: true,
            fillColor: Colors.grey[100],
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
          ),
          onTap: () => Get.dialog(DatePickerDialog(initialDate: DateTime.now(), firstDate: DateTime(1900), lastDate: DateTime.now())),
        ),
        const SizedBox(height: 15),
      ],
    );
  }

  Widget _buildPasswordField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("Mot de passe", style: TextStyle(fontWeight: FontWeight.w500)),
        const SizedBox(height: 8),
        Obx(() => TextField(
          controller: controller.passwordController,
          obscureText: !controller.state.isPasswordVisible.value,
          decoration: InputDecoration(
            prefixIcon: const Icon(Icons.lock_outline, size: 20),
            suffixIcon: IconButton(
              icon: Icon(controller.state.isPasswordVisible.value ? Icons.visibility : Icons.visibility_off, size: 20),
              onPressed: () => controller.togglePasswordVisibility(),
            ),
            filled: true,
            fillColor: Colors.grey[100],
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
          ),
        )),
      ],
    );
  }

  Widget _buildRememberMeOrTerms() {
    return Row(
      children: [
        SizedBox(
          height: 24, width: 24,
          child: Checkbox(value: true, onChanged: (val) {}, activeColor: Colors.black),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            controller.state.isRegisterMode.value
                ? "J'accepte les termes et conditions ainsi que la politique de confidentialité"
                : "Se souvenir de moi",
            style: const TextStyle(fontSize: 12),
          ),
        ),
      ],
    );
  }

  Widget _buildMainButton() {
    return Obx(() => ElevatedButton(
      onPressed: controller.state.isLoading.value ? null : () => controller.handleAuth(),
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF0097B2),
        minimumSize: const Size(double.infinity, 52),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      child: controller.state.isLoading.value
          ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
          : Text(controller.state.isRegisterMode.value ? "Créer un compte" : "Se connecter",
          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
    ));
  }

  Widget _buildGoogleButton() {
    return OutlinedButton(
      onPressed: () {},
      style: OutlinedButton.styleFrom(
        minimumSize: const Size(double.infinity, 52),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        side: BorderSide(color: Colors.grey[300]!),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.g_mobiledata, color: Colors.red, size: 30), // Icône Google alternative
          const SizedBox(width: 8),
          Text(
            controller.state.isRegisterMode.value ? "S'inscrire avec Google" : "Se connecter avec Google",
            style: const TextStyle(color: Colors.black87),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomLink() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(controller.state.isRegisterMode.value ? "Vous avez déjà un compte ? " : "Pas encore de compte ? "),
        GestureDetector(
          onTap: () => controller.toggleAuthMode(),
          child: Text(
            controller.state.isRegisterMode.value ? "Se connecter" : "Créer un compte",
            style: const TextStyle(color: Color(0xFF0097B2), fontWeight: FontWeight.bold),
          ),
        ),
      ],
    );
  }
}