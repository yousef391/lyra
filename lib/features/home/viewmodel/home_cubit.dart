import 'package:equatable/equatable.dart';

import '../../../core/base/base_cubit.dart';

class HomeState extends Equatable {
  const HomeState({this.counter = 0});

  final int counter;

  HomeState copyWith({int? counter}) {
    return HomeState(counter: counter ?? this.counter);
  }

  @override
  List<Object?> get props => [counter];
}

class HomeCubit extends BaseCubit<HomeState> {
  HomeCubit() : super(const HomeState());

  void increment() {
    safeEmit(state.copyWith(counter: state.counter + 1));
  }
}
