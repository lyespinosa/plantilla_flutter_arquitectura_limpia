import 'package:dartz/dartz.dart';
import 'package:plantilla_flutter_arquitectura_limpia/core/error/failures.dart';
import 'package:plantilla_flutter_arquitectura_limpia/core/usecases/usecase.dart';
import 'package:plantilla_flutter_arquitectura_limpia/features/auth/domain/entity/user_entity.dart';
import 'package:plantilla_flutter_arquitectura_limpia/features/auth/domain/repository/auth_repository.dart';

class LoginUseCase implements UseCase<UserEntity, LoginParams> {
  final AuthRepository repository;

  LoginUseCase({required this.repository});

  @override
  Future<Either<Failure, UserEntity>> call(LoginParams params) async {
    return await repository.login(
      correo: params.correo,
      contrasena: params.contrasena,
    );
  }
}

class LoginParams {
  final String correo;
  final String contrasena;

  LoginParams({required this.correo, required this.contrasena});
}
