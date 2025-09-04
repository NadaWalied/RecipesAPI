import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:untitled10/features/home/cubit/model_cubit.dart';

import 'features/home/view/wigets/home.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ModelCubit()..getDataCubit(),
      child: MaterialApp(home: Home(),),
    );
  }
}