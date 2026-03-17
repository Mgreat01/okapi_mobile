import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get/get.dart';
import 'package:okapi_zando/di/services/storage_service.dart';
import 'core/utils/app_routes.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: ".env");
  final storage = StorageService();
  String? token = await storage.getToken();

  String initialRoute = (token != null) ? AppRoutes.login : AppRoutes.login;

  runApp(OkapiZandoApp(initialRoute: initialRoute));
}

class OkapiZandoApp extends StatelessWidget {
  final String initialRoute;
  const OkapiZandoApp({super.key, required this.initialRoute});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Kapi Zando',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color(0xFF0097B2),
        useMaterial3: true,
      ),

      initialRoute: initialRoute,
      getPages: AppRoutes.pages,
    );
  }
}