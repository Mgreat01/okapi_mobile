import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:okapi_zando/module/auth/auth_binding.dart';
import 'package:okapi_zando/module/auth/login_page.dart';

class AppRoutes {
  static const String login = '/login';
  static const String home = '/home';


  static final pages = [
    GetPage(
      name: login,
      page: () => const LoginPage(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: home,
      page: () => const Scaffold(
        body: Center(child: Text("Bienvenue sur Kapi Zando")),
      ),
    ),
  ];
}