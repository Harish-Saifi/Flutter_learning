import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:learning_cubit_bloc/bloc/counter_bloc.dart';
import 'package:learning_cubit_bloc/cubit/counter_cubit.dart';
import 'package:learning_cubit_bloc/home2.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
         BlocProvider(create:(_) => CounterCubit()),
         BlocProvider(create: (_) => CounterBloc()),
      ],
      child: MaterialApp(
        title: 'Flutter Demo',
        theme: ThemeData(
          colorScheme: .fromSeed(seedColor: Colors.deepPurple),
        ),
        home: const MyHomePage2(title: 'Flutter Demo Home Page'),
      ),
    );
  }
}

