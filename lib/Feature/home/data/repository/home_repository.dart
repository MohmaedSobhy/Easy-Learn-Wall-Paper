import 'package:wall_paper_app/core/errors/failure_model.dart';

import '../model/photo_model.dart';
import 'package:dartz/dartz.dart';

abstract class HomeRepository {
  Future<Either<Failure, List<PhotoModel>>> fetchImages();
  Future<Either<Failure, List<PhotoModel>>> GetPupler();
}
