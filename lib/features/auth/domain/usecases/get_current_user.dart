import 'package:dartz/dartz.dart';
import 'package:plantilla_flutter_arquitectura_limpia/core/error/failures.dart';
import 'package:plantilla_flutter_arquitectura_limpia/core/usecases/usecase.dart';
import 'package:plantilla_flutter_arquitectura_limpia/features/auth/domain/entity/user_entity.dart';
import 'package:plantilla_flutter_arquitectura_limpia/features/auth/domain/repository/auth_repository.dart';

class GetCurrentUserUseCase implements UseCase<UserEntity?, NoParams> {
  final AuthRepository repository;

  GetCurrentUserUseCase({required this.repository});

  @override
  Future<Either<Failure, UserEntity?>> call(NoParams params) async {
    return await repository.getCurrentUser();
  }
}
