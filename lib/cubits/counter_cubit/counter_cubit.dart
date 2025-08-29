import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'counter_state.dart';

class CounterCubit extends Cubit<CounterState> {
  CounterCubit() : super(CounterState());
  int teamAPoints = 0;
  int teamBPoints = 0;
  counterIncrease({required int buttonNumber, required String teamName}) {
    if (teamName == 'A') {
      teamAPoints += buttonNumber;
    } else {
      teamBPoints += buttonNumber;
    }
    emit(CounterState());
  }

  reset() {
    teamAPoints = 0;
    teamBPoints = 0;
    emit(CounterState());
  }
}
