import 'package:equatable/equatable.dart';

abstract class CounterEvents extends Equatable {
  CounterEvents();

  @override
  List<Object> get props => [];
}

class IncrenmentCounter extends CounterEvents {}

class DecrenmentCounter extends CounterEvents {}
