import 'package:plantilla_flutter_arquitectura_limpia/features/auth/data/models/user_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract class AuthLocalDataSource {
  Future<void> cacheToken(String token);
  Future<String?> getCachedToken();
  Future<void> cacheUser(UserModel user);
  Future<UserModel?> getCachedUser();
  Future<void> clearCache();
}

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  final SharedPreferencesAsync sharedPreferences;
  static const String cachedToken = 'CACHED_TOKEN';
  static const String cachedUser = 'CACHED_USER';

  AuthLocalDataSourceImpl({required this.sharedPreferences});

  @override
  Future<void> cacheToken(String token) {
    throw UnimplementedError();
  }

  @override
  Future<String?> getCachedToken() {
    throw UnimplementedError();
  }

  @override
  Future<void> cacheUser(UserModel user) {
    throw UnimplementedError();
  }

  @override
  Future<UserModel?> getCachedUser() {
    throw UnimplementedError();
  }

  @override
  Future<void> clearCache() {
    throw UnimplementedError();
  }
}
