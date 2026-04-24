import 'package:get/get.dart';
import 'package:okapi_zando/di/services/storage_service.dart';
import 'package:okapi_zando/module/profil/profilState.dart';


class ProfileController extends GetxController {
  final StorageService _storage = StorageService();

  final state = ProfileState();

  @override
  void onInit() {
    super.onInit();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    try {
      state.isLoading.value = true;
      state.user.value = await _storage.getUser();
    } finally {
      state.isLoading.value = false;
    }
  }

  void toggleLogistics(bool value) => state.isSubscribedToLogistics.value = value;
}