import 'package:bloc/bloc.dart';

/// Cubit base que evita emisiones si el cubit está cerrado.
abstract class BaseCubit<S> extends Cubit<S> {
  BaseCubit(super.initialState);

  /// Emite nuevo estado sólo si el cubit sigue abierto.
  void safeEmit(S newState) {
    if (isClosed) return;
    emit(newState);
  }
}

