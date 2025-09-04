import 'package:dio/dio.dart';
import 'package:untitled10/features/home/model/lap_model.dart';

class LapData{
  final Dio dio=Dio();
  Future<List<LapModel>>  getDataLap()async{
    var response=await dio.get("https://dummyjson.com/recipes");
    List data=response.data['recipes'];
    List<LapModel> list=data.map((e)=>LapModel.fromJson(e)).toList();
    print(list[0].name);
    return list;

  }

}