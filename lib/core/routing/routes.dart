/// Définition centralisée de rutas avec nom et path.
class Routes {
  Routes._();

  static const AppRoute onboarding = AppRoute(
    path: '/onboarding',
    name: 'onboarding',
  );
  static const AppRoute login = AppRoute(path: '/login', name: 'login');
  static const AppRoute register = AppRoute(
    path: '/register',
    name: 'register',
  );
  static const AppRoute otpVerification = AppRoute(
    path: '/otp-verification',
    name: 'otpVerification',
  );
  static const AppRoute home = AppRoute(path: '/', name: 'home');
  static const AppRoute serviceDetail = AppRoute(
    path: '/service-detail',
    name: 'serviceDetail',
  );
}

class AppRoute {
  const AppRoute({required this.path, required this.name});

  final String path;
  final String name;
}
