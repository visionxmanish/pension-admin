import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pension_admin/core/storage/shared_pref_provider.dart';
import '../repository/auth_repository.dart';

final obscurePasswordProvider = StateProvider.autoDispose<bool>((ref) => true);

final emailControllerProvider = Provider.autoDispose<TextEditingController>((
  ref,
) {
  final controller = TextEditingController();
  ref.onDispose(() => controller.dispose());
  return controller;
});

final passwordControllerProvider = Provider.autoDispose<TextEditingController>((
  ref,
) {
  final controller = TextEditingController();
  ref.onDispose(() => controller.dispose());
  return controller;
});

// --- Auth Controller ---
class AuthController extends AutoDisposeAsyncNotifier<void> {
  @override
  FutureOr<void> build() {
    // Initial state setup, can integrate with auth repository later
  }

  Future<void> login(String email, String password) async {
    state = const AsyncValue.loading();
    try {
      final repository = ref.read(authRepositoryProvider);
      final response = await repository.login(email: email, password: password);

      // Save token to SharedPreferences (assuming the token field is named 'token' or 'access')
      final token =
          response['token'] ??
          response['access'] ??
          response['accessToken'] ??
          '';
      if (token != null && token.toString().isNotEmpty) {
        await SharedPrefProvider.instance.setString('token', token.toString());
      }

      state = const AsyncValue.data(null);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
}

final authControllerProvider =
    AsyncNotifierProvider.autoDispose<AuthController, void>(() {
      return AuthController();
    });
