abstract class BaseApiServices {
  Future<dynamic> getApi(
    String url, {
    Duration timeout = const Duration(seconds: 30),
  });

  Future<dynamic> postApi(
    dynamic data,
    String url, {
    Duration timeout = const Duration(seconds: 30),
  });
}
