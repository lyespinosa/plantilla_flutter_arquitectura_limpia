import 'package:dartz/dartz.dart';
import 'package:plantilla_flutter_arquitectura_limpia/core/error/failures.dart';
import 'package:plantilla_flutter_arquitectura_limpia/features/auth/domain/entity/user_entity.dart';

abstract class AuthRepository {
  Future<Either<Failure, UserEntity>> login({
    required String correo,
    required String contrasena,
  });

  Future<Either<Failure, void>> logout();

  Future<Either<Failure, UserEntity>> getCurrentUser();

  Future<Either<Failure, bool>> isAuthenticated();
}
