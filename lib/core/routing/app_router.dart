import 'package:go_router/go_router.dart';

import '../../features/auth/view/login_view.dart';
import '../../features/auth/view/otp_verification_view.dart';
import '../../features/auth/view/register_view.dart';
import '../../features/home/view/main_shell_view.dart';
import '../../features/onboarding/view/onboarding_view.dart';
import '../../features/service/view/service_detail_view.dart';
import 'routes.dart';

/// Router global avec configuration statique pour accès facile.
class AppRouter {
  AppRouter._();

  static final GoRouter router = GoRouter(
    initialLocation: Routes.onboarding.path,
    routes: [
      GoRoute(
        path: Routes.onboarding.path,
        name: Routes.onboarding.name,
        builder: (context, state) => const OnboardingView(),
      ),
      GoRoute(
        path: Routes.login.path,
        name: Routes.login.name,
        builder: (context, state) => const LoginView(),
      ),
      GoRoute(
        path: Routes.register.path,
        name: Routes.register.name,
        builder: (context, state) => const RegisterView(),
      ),
      GoRoute(
        path: Routes.otpVerification.path,
        name: Routes.otpVerification.name,
        builder: (context, state) {
          final email = state.extra as String?;
          return OtpVerificationView(email: email);
        },
      ),
      GoRoute(
        path: Routes.home.path,
        name: Routes.home.name,
        builder: (context, state) => const MainShellView(),
      ),
      GoRoute(
        path: Routes.serviceDetail.path,
        name: Routes.serviceDetail.name,
        builder: (context, state) {
          final extra = state.extra as Map<String, dynamic>;
          return ServiceDetailView(
            name: extra['name'] as String,
            price: extra['price'] as String,
            imageUrl: extra['imageUrl'] as String,
            rating: extra['rating'] as double?,
          );
        },
      ),
    ],
  );
}
