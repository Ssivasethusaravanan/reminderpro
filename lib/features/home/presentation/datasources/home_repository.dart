import 'package:dartz/dartz.dart';
import 'package:flow/core/errors/failiure.dart' show Failure, ServerFailure;

abstract class HomeRepository {
  Future<Either<Failure, Map<String, dynamic>>> getHomeStats();
  Stream<Either<Failure, Map<String, dynamic>>> watchHomeStats();
}
