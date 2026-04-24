import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:okapi_zando/module/auth/login_controller.dart';
import 'package:okapi_zando/module/profil/profileController.dart';

class ProfilPage extends StatelessWidget {
  final ProfileController controller = Get.put(ProfileController());
  final LoginController controller2 = Get.put(LoginController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7F9),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color(0xFF26C6DA),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Get.back(),
        ),
      ),
      body: Obx(() {
        if (controller.state.isLoading.value) {
          return const Center(child: CircularProgressIndicator(color: Color(0xFF26C6DA)));
        }

        final userData = controller.state.user.value;

        return SingleChildScrollView(
          child: Column(
            children: [
              _buildHeader(userData),
              _buildSectionTitle("Informations Personnelles"),
              _buildPersonalDetails(userData),
              _buildLogisticsSwitch(),
              _buildMenuPrincipal(),
              const SizedBox(height: 20),
              _buildLogoutButton(),
              const SizedBox(height: 30),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildHeader(userData) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 10, 20, 30),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF26C6DA), Color(0xFF42A5F5)],
        ),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 40,
            backgroundColor: Colors.white24,
            backgroundImage: (userData?.avatar != null && userData!.avatar!.isNotEmpty)
                ? NetworkImage(userData.avatar!)
                : null,
            child: (userData?.avatar == null || userData!.avatar!.isEmpty)
                ? const Icon(Icons.person, size: 40, color: Colors.white)
                : null,
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      userData?.name ?? "Utilisateur",
                      style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(color: Colors.orange[800], borderRadius: BorderRadius.circular(10)),
                      child: const Text("VIP", style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(userData?.phone ?? "N/A", style: const TextStyle(color: Colors.white70, fontSize: 13)),
                const SizedBox(height: 4),
                const Row(
                  children: [
                    Icon(Icons.location_on, color: Colors.white70, size: 14),
                    SizedBox(width: 5),
                    Text("D.R.Congo", style: TextStyle(color: Colors.white, fontSize: 12)),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      child: Text(title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.blueGrey)),
    );
  }

  Widget _buildPersonalDetails(userData) {
    return Container(
      color: Colors.white,
      child: Column(
        children: [
          _infoRow(Icons.phone_outlined, "Téléphone", userData?.phone ?? "---"),
          _infoRow(Icons.email_outlined, "Email", userData?.email ?? "---"),
          _infoRow(Icons.location_city_outlined, "Adresse", userData?.address ?? "Non renseignée"),
          _infoRow(Icons.person_outline, "Surnom", userData?.name?.split(' ')[0] ?? "---", hasEdit: true),
        ],
      ),
    );
  }

  Widget _infoRow(IconData icon, String label, String value, {bool hasEdit = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
      decoration: BoxDecoration(border: Border(bottom: BorderSide(color: Colors.grey[100]!))),
      child: Row(
        children: [
          Icon(icon, size: 20, color: Colors.grey[400]),
          const SizedBox(width: 15),
          Text(label, style: TextStyle(color: Colors.grey[600])),
          const Spacer(),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w500)),
          if (hasEdit) const Icon(Icons.chevron_right, size: 18, color: Colors.grey),
        ],
      ),
    );
  }

  Widget _buildLogisticsSwitch() {
    return Container(
      margin: const EdgeInsets.only(top: 10),
      padding: const EdgeInsets.all(16),
      color: Colors.white,
      child: Row(
        children: [
          const Expanded(
            child: Text("Notifications logistiques", style: TextStyle(fontWeight: FontWeight.w500)),
          ),
          Obx(() => Switch(
            value: controller.state.isSubscribedToLogistics.value,
            onChanged: (val) => controller.toggleLogistics(val),
            activeColor: const Color(0xFF00BFA5),
          )),
        ],
      ),
    );
  }

  Widget _buildMenuPrincipal() {
    return Container(
      margin: const EdgeInsets.only(top: 10),
      color: Colors.white,
      child: Column(
        children: [
          _menuItem(Icons.inventory_2_outlined, "Mes commandes"),
          _menuItem(Icons.account_balance_wallet_outlined, "Mon Portefeuille"),
          _menuItem(Icons.favorite_border, "Ma liste d'envie"),
        ],
      ),
    );
  }

  Widget _menuItem(IconData icon, String title) {
    return ListTile(
      leading: Icon(icon, color: const Color(0xFF00BFA5)),
      title: Text(title, style: const TextStyle(fontSize: 14)),
      trailing: const Icon(Icons.chevron_right, size: 18),
      onTap: () {},
    );
  }

  Widget _buildLogoutButton() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: OutlinedButton.icon(
        onPressed: () => controller2.logout(),
        icon: const Icon(Icons.logout, color: Colors.redAccent),
        label: const Text("Déconnexion", style: TextStyle(color: Colors.redAccent)),
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(double.infinity, 50),
          side: const BorderSide(color: Colors.redAccent),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
      ),
    );
  }
}