import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:plantilla_flutter_arquitectura_limpia/core/network/bearer_token_interceptor.dart';
import 'package:plantilla_flutter_arquitectura_limpia/core/network/logger_interceptor.dart';
import 'package:plantilla_flutter_arquitectura_limpia/core/secrets/app_secrets.dart';
import 'package:plantilla_flutter_arquitectura_limpia/features/auth/data/datasource/auth_local_datasource.dart';
import 'package:plantilla_flutter_arquitectura_limpia/features/auth/data/datasource/auth_remote_datasource.dart';
import 'package:plantilla_flutter_arquitectura_limpia/features/auth/data/repository/auth_repository_impl.dart';
import 'package:plantilla_flutter_arquitectura_limpia/features/auth/domain/repository/auth_repository.dart';
import 'package:plantilla_flutter_arquitectura_limpia/features/auth/domain/usecases/check_auth_usecase.dart';
import 'package:plantilla_flutter_arquitectura_limpia/features/auth/domain/usecases/get_current_user.dart';
import 'package:plantilla_flutter_arquitectura_limpia/features/auth/domain/usecases/login_usecase.dart';
import 'package:plantilla_flutter_arquitectura_limpia/features/auth/domain/usecases/logout_usecase.dart';
import 'package:shared_preferences/shared_preferences.dart';

final sl = GetIt.instance;

Future init() async {
  sl.registerLazySingleton(() => LoginUseCase(repository: sl()));
  sl.registerLazySingleton(() => LogoutUseCase(repository: sl()));
  sl.registerLazySingleton(() => GetCurrentUserUseCase(repository: sl()));
  sl.registerLazySingleton(() => CheckAuthUseCase(repository: sl()));

  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      authRemoteDataSource: sl(),
      authLocalDataSource: sl(),
    ),
  );

  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(dio: sl()),
  );

  sl.registerLazySingleton<AuthLocalDataSource>(
    () => AuthLocalDataSourceImpl(sharedPreferences: sl()),
  );

  sl.registerLazySingleton<SharedPreferencesAsync>(
    () => SharedPreferencesAsync(),
  );

  sl.registerLazySingleton<Dio>(() {
    final dio = Dio(
      BaseOptions(
        baseUrl: AppSecrets.baseUrlApi,
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
        headers: {'Accept': 'application/json'},
      ),
    );

    dio.interceptors.add(BearerTokenInterceptor(authLocalDataSource: sl()));

    dio.interceptors.add(LoggerInterceptor());

    return dio;
  });
}
