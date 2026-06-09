import 'package:dartz/dartz.dart';
import 'package:plantilla_flutter_arquitectura_limpia/core/error/exceptions.dart';
import 'package:plantilla_flutter_arquitectura_limpia/core/error/failures.dart';
import 'package:plantilla_flutter_arquitectura_limpia/features/auth/data/datasource/auth_local_datasource.dart';
import 'package:plantilla_flutter_arquitectura_limpia/features/auth/data/datasource/auth_remote_datasource.dart';
import 'package:plantilla_flutter_arquitectura_limpia/features/auth/domain/entity/user_entity.dart';
import 'package:plantilla_flutter_arquitectura_limpia/features/auth/domain/repository/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSourceImpl authRemoteDataSource;
  final AuthLocalDataSourceImpl authLocalDataSource;

  AuthRepositoryImpl({
    required this.authRemoteDataSource,
    required this.authLocalDataSource,
  });

  @override
  Future<Either<Failure, UserEntity>> login({
    required String correo,
    required String contrasena,
  }) async {
    try {
      final token = await authRemoteDataSource.login(correo, contrasena);
      await authLocalDataSource.cacheToken(token);
      final userResponse = await authRemoteDataSource.getUser();
      await authLocalDataSource.cacheUser(userResponse);

      return Right(userResponse);
    } on JsonParsingException catch (e) {
      return Left(JsonParsingFailure(e.message));
    } on ModelMappingException catch (e) {
      return Left(ModelMappingFailure(e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, UserEntity>> getCurrentUser() {
    throw UnimplementedError();
  }

  @override
  Future<Either<Failure, bool>> isAuthenticated() {
    throw UnimplementedError();
  }

  @override
  Future<Either<Failure, void>> logout() {
    throw UnimplementedError();
  }
}
