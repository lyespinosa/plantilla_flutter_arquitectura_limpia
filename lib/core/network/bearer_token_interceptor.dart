import 'package:dio/dio.dart';
import 'package:plantilla_flutter_arquitectura_limpia/features/auth/data/datasource/auth_local_datasource.dart';

class BearerTokenInterceptor extends Interceptor {
  final AuthLocalDataSource authLocalDataSource;

  BearerTokenInterceptor({required this.authLocalDataSource});

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final token = await authLocalDataSource.getCachedToken();

    if (token != null) {
      options.headers['Authorization'] = 'Bearer $token';
    }

    handler.next(options);
  }
}
