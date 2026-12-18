class AppUrl {
  AppUrl._();

  static const String baseUrl = 'https://fakestoreapi.com';
  static const String productsApi = '$baseUrl/products';

  static String productApi(int id) => '$productsApi/$id';
}
