import 'package:quizz_app/util/API/api_endpoint.dart';

class ServerUrl {
  ServerUrl._();

  /// URL gambar dari server memakai host APP_URL (mis. localhost:8080) yang tidak
  /// terjangkau emulator. Host-nya diganti dengan host yang dipakai ApiEndpoint.baseUrl.
  static String? perbaikiHost(String? url) {
    if (url == null || url.isEmpty) return null;

    final hostServer = Uri.parse(ApiEndpoint.baseUrl);
    return Uri.parse(url)
        .replace(
          scheme: hostServer.scheme,
          host: hostServer.host,
          port: hostServer.port,
        )
        .toString();
  }
}