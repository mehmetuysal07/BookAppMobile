import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:book_mobile/core/router/app_router.dart';

class AuthInterceptor extends Interceptor {
  final FlutterSecureStorage _storage;

  AuthInterceptor(this._storage);

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    // Token'ı güvenli depolamadan al
    final token = await _storage.read(key: 'auth_token');

    // Eğer token varsa header'a ekle
    if (token != null) {
      options.headers['Authorization'] = 'Bearer $token';
    }

    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    // 401 Unauthorized hatası gelirse (Token süresi dolmuş veya geçersiz)
    if (err.response?.statusCode == 401) {
      // Token'ı sil
      await _storage.delete(key: 'auth_token');

      // Kullanıcıyı login sayfasına yönlendir (Router üzerinden yapılacak, burası sadece tetikleyici)
      // Not: Burada doğrudan context'e erişimimiz olmadığı için router üzerinden işlem yapılması önerilir.
      // Basitlik adına burada token siliyoruz, UI tarafında veya router refresh listenable ile yönlendirme yapılabilir.
      // Bu örnekte AppRouter'ın auth durumunu dinlemesi için bir mekanizma kuracağız.
    }
    handler.next(err);
  }
}
