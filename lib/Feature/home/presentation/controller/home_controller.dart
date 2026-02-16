import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wall_paper_app/Feature/home/data/repository/home_repository_implmentations.dart';
import 'package:wall_paper_app/Feature/home/presentation/controller/home_state.dart';
import 'package:wall_paper_app/core/services/get_it_services.dart';

class HomeController extends Cubit<HomeState> {
  HomeController() : super(InitialHomeState());

  Future<void> loadingPopulerPhotos() async {
    emit(LoadingHomeState());
    HomeRepositoryImplmentations homeRepo =
        GetItServices.getIt<HomeRepositoryImplmentations>();
    var result = await homeRepo.fetchImages();
    result.fold(
      (error) {
        emit(FailedHomeState(error.toString()));
      },
      (data) {
        emit(SuccessHomeState(data));
      },
    );
  }
}
