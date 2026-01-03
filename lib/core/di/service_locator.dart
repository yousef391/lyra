import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';

import '../routing/app_router.dart';

/// Punto único para registrar dependencias con GetIt.
class ServiceLocator {
  ServiceLocator._();

  static final GetIt instance = GetIt.instance;

  /// Inicializa dependencias síncronamente al arranque de la app.
  static Future<void> init() async {
    _registerRouting();
    // Agrega aquí otras dependencias (apis, repos, cubits, etc).
  }

  static void _registerRouting() {
    if (instance.isRegistered<GoRouter>()) return;
    instance.registerLazySingleton<GoRouter>(() => AppRouter.router);
  }
}
