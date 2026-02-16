import 'package:get_it/get_it.dart';
import 'package:wall_paper_app/Feature/home/data/repository/home_repository_implmentations.dart';

abstract class GetItServices {
  static final getIt = GetIt.instance;

  static void Setup() {
    getIt.registerSingleton<HomeRepositoryImplmentations>(
      HomeRepositoryImplmentations(),
    );
  }
}
