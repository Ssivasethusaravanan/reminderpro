import 'package:dartz/dartz.dart';
import 'package:flow/core/errors/failiure.dart' show Failure, ServerFailure;
import '../datasources/home_remote_datasource.dart';
import 'home_repository.dart';

class HomeRepositoryImpl implements HomeRepository {
  final HomeRemoteDataSource remoteDataSource;
  final String userId; // TODO: Get from Auth Service

  HomeRepositoryImpl({
    required this.remoteDataSource,
    this.userId = 'demo_user', // Temporary hardcoded user
  });

  @override
  Future<Either<Failure, Map<String, dynamic>>> getHomeStats() async {
    try {
      final stats = await remoteDataSource.getHomeStats(userId);
      return Right(stats);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Stream<Either<Failure, Map<String, dynamic>>> watchHomeStats() {
    try {
      return remoteDataSource.watchHomeStats(userId).map((stats) {
        return Right<Failure, Map<String, dynamic>>(stats);
      }).handleError((error) {
        return Left<Failure, Map<String, dynamic>>(
            ServerFailure(error.toString()));
      });
    } catch (e) {
      return Stream.value(Left(ServerFailure(e.toString())));
    }
  }
}
