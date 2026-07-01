import 'package:dio/dio.dart';

class AuthApi {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: 'http://127.0.0.1:8000',
      connectTimeout: const Duration(seconds: 5),
      receiveTimeout: const Duration(seconds: 5),
    ),
  );

  Future<void> sendOtp(String phoneNumber) async {
    await _dio.post('/auth/send-otp', data: {'phone_number': phoneNumber});
  }

  Future<Map<String, dynamic>> verifyOtp(String phoneNumber, String otp) async {
    final response = await _dio.post(
      '/auth/verify-otp',
      data: {'phone_number': phoneNumber, 'otp': otp},
    );
    return response.data as Map<String, dynamic>;
  }
}
