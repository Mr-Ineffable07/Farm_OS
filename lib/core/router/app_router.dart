import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../features/auth/presentation/phone_entry_screen.dart';
import '../../features/auth/presentation/otp_verify_screen.dart';
import '../../features/auth/presentation/home_screen.dart';
import '../../features/auth/domain/auth_state.dart';
import '../../features/auth/presentation/auth_controller.dart';
import '../../features/equipment_rental/presentation/equipment_list_screen.dart';
import '../../features/equipment_rental/presentation/add_equipment_screen.dart';
import '../../features/weather/presentation/weather_screen.dart';

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/',
    refreshListenable: GoRouterRefreshStream(ref),
    redirect: (context, state) {
      final authState = ref.read(authControllerProvider);
      final isAuthenticated = authState.status == AuthStatus.authenticated;
      final isOnAuthScreens =
          state.matchedLocation == '/' || state.matchedLocation == '/otp';

      if (!isAuthenticated && !isOnAuthScreens) return '/';
      if (isAuthenticated && isOnAuthScreens) return '/home';
      return null;
    },
    routes: [
      GoRoute(path: '/', builder: (context, state) => const PhoneEntryScreen()),
      GoRoute(
        path: '/otp',
        builder: (context, state) => const OtpVerifyScreen(),
      ),
      GoRoute(path: '/home', builder: (context, state) => const HomeScreen()),
      GoRoute(
        path: '/equipment',
        builder: (context, state) => const EquipmentListScreen(),
      ),
      GoRoute(
        path: '/equipment/add',
        builder: (context, state) => const AddEquipmentScreen(),
      ),
      GoRoute(
        path: '/weather',
        builder: (context, state) => const WeatherScreen(),
      ),
    ],
  );
});

class GoRouterRefreshStream extends ChangeNotifier {
  GoRouterRefreshStream(Ref ref) {
  ref.listen<AuthState>(
    authControllerProvider,
    (_, _) => notifyListeners(),
  );
}
}
