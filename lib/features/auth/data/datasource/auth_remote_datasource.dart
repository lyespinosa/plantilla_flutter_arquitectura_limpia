import 'package:dio/dio.dart';
import 'package:plantilla_flutter_arquitectura_limpia/features/auth/data/models/user_model.dart';

abstract class AuthRemoteDataSource {
  Future<String> login(String correo, String contrasena);
  Future<UserModel> getUser();
  Future<void> logout();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final Dio dio;

  AuthRemoteDataSourceImpl({required this.dio});

  @override
  Future<String> login(String correo, String contrasena) {
    throw UnimplementedError();
  }

  @override
  Future<UserModel> getUser() {
    throw UnimplementedError();
  }

  @override
  Future<void> logout() {
    throw UnimplementedError();
  }
}
