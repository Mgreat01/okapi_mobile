import '../../models/user_model.dart';

abstract class AuthService {
  Future<UserModel?> login(String identifier, String password);
  Future<UserModel?> register(UserModel user, String password);
  Future<void> loginWithGoogle();
}