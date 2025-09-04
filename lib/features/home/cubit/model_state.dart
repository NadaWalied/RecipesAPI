import 'package:untitled10/features/home/model/lap_model.dart';
sealed class ModelState {}

final class ModelInitial extends ModelState {}
final class ModelLoding extends ModelState {}
final class ModelSuccess extends ModelState {
  final List<LapModel>lap;
  ModelSuccess({required this.lap});
}

