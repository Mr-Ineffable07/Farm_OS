import 'user_model.dart';

enum AuthStatus { initial, otpSent, verifying, authenticated, error }

class AuthState {
  final AuthStatus status;
  final String? phoneNumber;
  final UserModel? user;
  final String? errorMessage;

  const AuthState({
    this.status = AuthStatus.initial,
    this.phoneNumber,
    this.user,
    this.errorMessage,
  });

  AuthState copyWith({
    AuthStatus? status,
    String? phoneNumber,
    UserModel? user,
    String? errorMessage,
  }) {
    return AuthState(
      status: status ?? this.status,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      user: user ?? this.user,
      errorMessage: errorMessage,
    );
  }
}
