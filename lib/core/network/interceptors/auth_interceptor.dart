import 'package:dio/dio.dart';
import '../../services/storage/storage_service.dart';
import '../../storage/secure_storage_keys.dart';

/// Injects auth tokens into requests.
class AuthInterceptor extends Interceptor {
  final StorageService _storageService;

  AuthInterceptor(this._storageService);

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final token = await _storageService.getString(SecureStorageKeys.authToken);
    if (token != null) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    super.onRequest(options, handler);
  }
}
