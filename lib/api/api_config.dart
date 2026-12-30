/// Alamat backend API (notification_api).
///
/// Bisa diganti saat menjalankan aplikasi tanpa mengubah kode:
///   flutter run --dart-define=API_BASE_URL=https://staleness-unworn-unworldly.ngrok-free.dev/api
class ApiConfig {
  ApiConfig._();

  static const String baseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'https://staleness-unworn-unworldly.ngrok-free.dev/api',
  );

  /// Batas waktu menunggu respons server.
  static const Duration timeout = Duration(seconds: 15);
}