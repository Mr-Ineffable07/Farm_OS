import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/auth_api.dart';
import '../domain/auth_state.dart';
import '../domain/user_model.dart';
import 'package:flutter/foundation.dart';

class AuthController extends StateNotifier<AuthState> {
  final AuthApi _authApi;

  AuthController(this._authApi) : super(const AuthState());

  Future<void> sendOtp(String phoneNumber) async {
    try {
      await _authApi.sendOtp(phoneNumber);
      state = state.copyWith(
        status: AuthStatus.otpSent,
        phoneNumber: phoneNumber,
      );
    } catch (e) {
      state = state.copyWith(
        status: AuthStatus.error,
        errorMessage: 'Failed to send OTP. Please try again.',
      );
    }
  }

  Future<void> verifyOtp(String otp) async {
    state = state.copyWith(status: AuthStatus.verifying);

    try {
      final result = await _authApi.verifyOtp(state.phoneNumber ?? '', otp);
      final user = UserModel.fromJson(result['user'] as Map<String, dynamic>);

      state = state.copyWith(status: AuthStatus.authenticated, user: user);
    } catch (e) {
      // ignore: avoid_print
      debugPrint('VERIFY OTP ERROR: $e');
      state = state.copyWith(
        status: AuthStatus.error,
        errorMessage: 'Incorrect OTP. Please try again.',
      );
    }
  }

  void logout() {
    state = const AuthState();
  }
}

final authControllerProvider = StateNotifierProvider<AuthController, AuthState>(
  (ref) {
    return AuthController(AuthApi());
  },
);
