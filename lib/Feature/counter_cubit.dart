import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wall_paper_app/Feature/counter_state.dart';

class CounterCubit extends Cubit<CounterState> {
  CounterCubit() : super(InitialState());

  int value = 0;
  void incremant() {
    value++;
    emit(IncremantState());
  }

  void decremant() {
    value--;
    emit(DecremantState());
  }
}
