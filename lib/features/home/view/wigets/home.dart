import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:untitled10/features/home/view/wigets/success_widget.dart';

import '../../cubit/model_cubit.dart';
import '../../cubit/model_state.dart';
import 'lodingWidget.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey,
      appBar: AppBar(
        centerTitle: true,
        title: Text("Recipes"),),
      body: BlocBuilder<ModelCubit, ModelState>(
        builder: (context, state){
          if (state is ModelSuccess) {
                return SuccessWidget(list: state.lap);
          }
          return LodingWidget();
        }
      )
    );
  }
}
