

import 'package:bloc/bloc.dart';
import 'package:untitled10/features/home/model/lap_data.dart';
import 'model_state.dart';

class ModelCubit extends Cubit<ModelState> {
  ModelCubit() : super(ModelInitial());
   LapData lap=LapData();
  getDataCubit()async{
    emit(ModelLoding());
    final data = await lap.getDataLap();

    emit(ModelSuccess(lap:data));
  }
}
