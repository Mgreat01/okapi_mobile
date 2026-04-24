import 'package:dio/dio.dart' as d;
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get/get.dart';
import 'package:okapi_zando/di/services/storage_service.dart';
import '../../services/auth/auth_service.dart';
import '../../models/user_model.dart';

class AuthServiceImpl extends GetxService implements AuthService {
  final String _baseUrl = dotenv.env['BASE_URL'] ?? '';

  final d.Dio _dio = d.Dio();

  final StorageService _storage = StorageService();

  @override
  Future<UserModel?> login(String identifier, String password) async {
    try {
      final response = await _dio.post("$_baseUrl/api/login", data: {
        "email": identifier,
        "password": password,
      });

      if (response.statusCode == 200) {
        final token = response.data['token'];
        final user = UserModel.fromJson(response.data['user'], token: token);
        await _storage.saveToken(token);
        await _storage.saveUser(user);

        return user;
      }
    } on d.DioException catch (e) {
      _handleError(e);
    }
    return null;
  }

  @override
  Future<UserModel?> register(UserModel user, String password) async {
    try {
      Map<String, dynamic> data = {
        "name": user.name,
        "email": user.email,
        "password": password,
        "password_confirmation": password,
        "phone": user.phone,
        "address": user.address,
      };
      if (user.avatar != null && user.avatar!.isNotEmpty) {
        data["avatar"] = await d.MultipartFile.fromFile(
            user.avatar!,
            filename: user.avatar!.split('/').last
        );
      }

      d.FormData formData = d.FormData.fromMap(data);

      final response = await _dio.post("$_baseUrl/api/register", data: formData);

      if (response.statusCode == 201) {
        final token = response.data['token'];
        await _storage.saveToken(token);

        return UserModel.fromJson(
            response.data['user'],
            token: token
        );
      }
    } on d.DioException catch (e) {
      _handleError(e);
    }
    return null;
  }

  void _handleError(d.DioException e) {

    debugPrint("--- DIO ERROR RESPONSE ---");
    debugPrint("Status Code: ${e.response?.statusCode}");
    debugPrint("Data: ${e.response?.data}");
    debugPrint("-------------------------");
    String message = "Une erreur est survenue";

    if (e.response != null) {
      final data = e.response?.data;

      if (data is Map) {
       if (data['errors'] != null && data['errors'] is Map) {
          final Map<String, dynamic> errors = data['errors'];
          final firstKey = errors.keys.first;
          if (errors[firstKey] is List && (errors[firstKey] as List).isNotEmpty) {
            message = errors[firstKey][0];
          }
        }
        else if (data['message'] != null) {
          message = data['message'];
        }
      } else if (data is String) {
        message = data;
      }
    } else if (e.type == d.DioExceptionType.connectionTimeout) {
      message = "Le serveur ne répond pas. Vérifiez votre connexion.";
    }
    void _handleError(d.DioException e) {
      String message = "Une erreur est survenue";

      if (e.response != null) {
        final data = e.response?.data;
        if (data is Map) {
          if (data['errors'] != null && data['errors'] is Map) {
            final Map<String, dynamic> errors = data['errors'];
            final firstKey = errors.keys.first;
            if (errors[firstKey] is List && (errors[firstKey] as List).isNotEmpty) {
              message = errors[firstKey][0];
            }
          } else if (data['message'] != null) {
            message = data['message'];
          }
        } else if (data is String) {
          message = data;
        }
      } else if (e.type == d.DioExceptionType.connectionTimeout) {
        message = "Le serveur ne répond pas. Vérifiez votre connexion.";
      }

      Get.rawSnackbar(
        message: message,
        backgroundColor: Colors.redAccent,
        snackPosition: SnackPosition.BOTTOM,
        margin: const EdgeInsets.all(15),
        borderRadius: 10,
        duration: const Duration(seconds: 4),
        icon: const Icon(Icons.error_outline, color: Colors.white),
      );
    }
  }

  @override
  Future<void> loginWithGoogle() async {
    // À implémenter apres
  }
}