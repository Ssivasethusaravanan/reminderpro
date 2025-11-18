import 'package:dartz/dartz.dart';
import 'package:flow/core/errors/failiure.dart';
import 'package:flow/features/auth/domain/repository/auth_repository.dart';

class SignOutUseCase {
  final AuthRepository repository;

  SignOutUseCase(this.repository);

  Future<Either<Failure, void>> call() async {
    return await repository.signOut();
  }
}
