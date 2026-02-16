import 'package:wall_paper_app/Feature/home/data/model/photo_model.dart';

abstract class HomeState {}

class InitialHomeState extends HomeState {}

class LoadingHomeState extends HomeState {}

class SuccessHomeState extends HomeState {
  final List<PhotoModel> photos;

  SuccessHomeState(this.photos);
}

class FailedHomeState extends HomeState {
  final String error;
  FailedHomeState(this.error);
}
