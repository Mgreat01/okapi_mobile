import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:okapi_zando/module/auth/auth_binding.dart';
import 'package:okapi_zando/module/auth/login_page.dart';
import 'package:okapi_zando/module/profil/profil.dart';

class AppRoutes {
  static const String login = '/login';
  static  String home = '/home';


  static final pages = [
    GetPage(
      name: login,
      page: () => const LoginPage(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: home,
      page: () =>  Scaffold(
        appBar: AppBar(
          title: Text("Accueil"),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => Get.back(),
          ),

        ),
        body: Center(child: Text("Bienvenue sur oKapi Zando")),
      ),
    ),
    GetPage(
      name: '/profil',
      page: () =>  ProfilPage(),
    ),
  ];
}