import 'package:basketball_points_counter/cubits/counter_cubit/counter_cubit.dart';
import 'package:basketball_points_counter/widgets/custom_button.dart';
import 'package:basketball_points_counter/widgets/teamA_item.dart';
import 'package:basketball_points_counter/widgets/teamB_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeViewBody extends StatelessWidget {
  const HomeViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(child: SizedBox(height: 50)),
        SliverToBoxAdapter(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(child: TeamAItem()),
              SizedBox(height: 420, child: VerticalDivider(width: 70)),
              Expanded(child: TeamBItem()),
            ],
          ),
        ),
        SliverToBoxAdapter(child: SizedBox(height: 50)),
        SliverFillRemaining(
          hasScrollBody: false,
          child: Column(
            children: [
              Expanded(child: SizedBox()),
              CustomButton(
                buttonText: 'Reset',
                counterIncrease: () {
                  BlocProvider.of<CounterCubit>(context).reset();
                },
              ),
              SizedBox(height: 50),
            ],
          ),
        ),
      ],
    );
  }
}
