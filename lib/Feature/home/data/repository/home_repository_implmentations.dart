import 'package:dartz/dartz.dart';
import 'package:wall_paper_app/Feature/home/data/model/photo_model.dart';
import 'package:wall_paper_app/Feature/home/data/repository/home_repository.dart';
import 'package:wall_paper_app/core/api/api_end_point.dart';
import 'package:wall_paper_app/core/api/dio_services.dart';
import 'package:dio/dio.dart';
import 'package:wall_paper_app/core/errors/failure_model.dart';

class HomeRepositoryImplmentations implements HomeRepository {
  @override
  Future<Either<Failure, List<PhotoModel>>> fetchImages() async {
    try {
      List<PhotoModel> photos = [];
      Response response = await DioService.getData(
        url: '${ApiEndPoint.populerPhoto}?page=1&perPage=100',
        token: ApiEndPoint.token,
      );

      for (var item in response.data['photos']) {
        photos.add(PhotoModel.fromJson(item));
      }
      return Right(photos);
    } catch (e) {
      return Left(Failure(errorMessage: e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<PhotoModel>>> GetPupler() {
    throw UnimplementedError();
  }
}
