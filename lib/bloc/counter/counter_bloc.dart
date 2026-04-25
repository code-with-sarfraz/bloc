import 'package:bloc/bloc.dart';
import 'package:bloc_project/bloc/counter/counter_events.dart';
import 'package:bloc_project/bloc/counter/counter_states.dart';

class CounterBloc extends Bloc<CounterEvents, CounterStates> {
  CounterBloc() : super(CounterStates()) {
    on<IncrenmentCounter>(_increment);
    on<DecrenmentCounter>(_decrenment);
  }
  void _increment(IncrenmentCounter event, Emitter<CounterStates> emit) {
    emit(state.copyWith(counter: state.counter + 1));
  }

  void _decrenment(DecrenmentCounter event, Emitter<CounterStates> emit) {
    emit(state.copyWith(counter: state.counter - 1));
  }
}
