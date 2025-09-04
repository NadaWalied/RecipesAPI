import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:dio/dio.dart';

import 'core/bloc/bloc_ob.dart';
import 'features/home/model/lap_data.dart';
import 'main.dart';
import 'my_app.dart';
void main(){
  Bloc.observer=MyBlocObserver();
  LapData lap=LapData();
  lap.getDataLap();


  runApp(MyApp());
}
final Dio dio=Dio();
getData()async{
  var response=await dio.get("https://dummyjson.com/recipes");
  List data=response.data['recipes'];
  print(data);

}


