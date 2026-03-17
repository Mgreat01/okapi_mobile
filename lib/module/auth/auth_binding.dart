import 'package:get/get.dart';
import 'package:okapi_zando/core/services_impl/auth/auth_service_impl.dart';
import 'package:okapi_zando/module/auth/login_controller.dart';
import '../../../core/services/auth/auth_service.dart';


class AuthBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AuthService>(() => AuthServiceImpl());
    Get.lazyPut(() => LoginController());
  }
}