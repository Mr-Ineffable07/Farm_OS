import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_theme.dart';
import 'auth_controller.dart';
import '../domain/auth_state.dart';

class OtpVerifyScreen extends ConsumerStatefulWidget {
  const OtpVerifyScreen({super.key});

  @override
  ConsumerState<OtpVerifyScreen> createState() => _OtpVerifyScreenState();
}

class _OtpVerifyScreenState extends ConsumerState<OtpVerifyScreen> {
  final _otpController = TextEditingController();

  @override
  void dispose() {
    _otpController.dispose();
    super.dispose();
  }

  Future<void> _handleVerify() async {
    final authState = ref.read(authControllerProvider);
    if (authState.status == AuthStatus.verifying) return;
    final otp = _otpController.text.trim();
    if (otp.length != 6) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Enter the 6-digit code')));
      return;
    }
    await ref.read(authControllerProvider.notifier).verifyOtp(otp);
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authControllerProvider);
    final isVerifying = authState.status == AuthStatus.verifying;

    return Scaffold(
      backgroundColor: FarmOSColors.cream,
      appBar: AppBar(
        backgroundColor: FarmOSColors.deepGreen,
        leading: const BackButton(color: Colors.white),
        title: const Text('Verify OTP'),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(3),
          child: Container(height: 3, color: FarmOSColors.amber),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 16),
            const Text('🔐', style: TextStyle(fontSize: 40)),
            const SizedBox(height: 16),
            const Text(
              'Enter verification code',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: FarmOSColors.nearBlack,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'Code sent to +91 ${authState.phoneNumber ?? ''}',
              style: const TextStyle(fontSize: 14, color: FarmOSColors.grey),
            ),
            const SizedBox(height: 32),
            TextField(
              controller: _otpController,
              keyboardType: TextInputType.number,
              maxLength: 6,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                letterSpacing: 12,
                color: FarmOSColors.nearBlack,
              ),
              decoration: const InputDecoration(
                hintText: '------',
                hintStyle: TextStyle(
                  letterSpacing: 8,
                  color: FarmOSColors.grey,
                  fontSize: 24,
                  fontWeight: FontWeight.w300,
                ),
                counterText: '',
              ),
            ),
            if (authState.status == AuthStatus.error &&
                authState.errorMessage != null)
              Padding(
                padding: const EdgeInsets.only(top: 12),
                child: Row(
                  children: [
                    const Icon(
                      Icons.error_outline,
                      color: Colors.red,
                      size: 16,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      authState.errorMessage!,
                      style: const TextStyle(color: Colors.red, fontSize: 13),
                    ),
                  ],
                ),
              ),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: isVerifying ? null : _handleVerify,
                child: isVerifying
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : const Text('Verify & Continue'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
