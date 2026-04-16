import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pension_admin/constants/api_constants.dart';
import 'package:pension_admin/core/network/dio_client.dart';

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepository(DioClient.instance);
});

class AuthRepository {
  final DioClient _dioClient;

  AuthRepository(this._dioClient);

  Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    final response = await _dioClient.post(
      ApiConstants.authLogin,
      data: {"email": email, "password": password},
    );
    return response as Map<String, dynamic>;
  }
}
