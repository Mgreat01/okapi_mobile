import 'package:get/get.dart';
import '../../core/models/user_model.dart';

class ProfileState {
  final user = Rxn<UserModel>();
  final isLoading = true.obs;
  final isSubscribedToLogistics = true.obs;
}