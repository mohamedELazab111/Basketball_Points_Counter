import 'package:basketball_points_counter/cubits/counter_cubit/counter_cubit.dart';
import 'package:basketball_points_counter/widgets/home_view_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Points Counter', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.orange,
      ),
      body: BlocBuilder<CounterCubit, CounterState>(
        builder: (context, state) {
          return HomeViewBody();
        },
      ),
    );
  }
}
