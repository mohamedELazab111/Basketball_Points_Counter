import 'package:basketball_points_counter/cubits/counter_cubit/counter_cubit.dart';
import 'package:basketball_points_counter/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TeamAItem extends StatelessWidget {
  const TeamAItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text('Team A', style: TextStyle(fontSize: 32)),
        SizedBox(
          height: MediaQuery.sizeOf(context).height * .2,
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              BlocProvider.of<CounterCubit>(context).teamAPoints.toString(),
              style: TextStyle(fontSize: 150),
            ),
          ),
        ),
        CustomButton(
          buttonText: 'Add 1 Point',
          counterIncrease: () {
            BlocProvider.of<CounterCubit>(
              context,
            ).counterIncrease(buttonNumber: 1, teamName: 'A');
          },
        ),
        SizedBox(height: 16),
        CustomButton(
          buttonText: 'Add 2 Point',
          counterIncrease: () {
            BlocProvider.of<CounterCubit>(
              context,
            ).counterIncrease(buttonNumber: 2, teamName: 'A');
          },
        ),
        SizedBox(height: 16),
        CustomButton(
          buttonText: 'Add 3 Point',
          counterIncrease: () {
            BlocProvider.of<CounterCubit>(
              context,
            ).counterIncrease(buttonNumber: 3, teamName: 'A');
          },
        ),
      ],
    );
  }
}
