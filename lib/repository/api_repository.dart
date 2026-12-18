import 'package:shopping_app/data/app_exception.dart';
import 'package:shopping_app/data/network/network_api_services.dart';
import 'package:shopping_app/models/product_model.dart';
import 'package:shopping_app/res/app_url/app_url.dart';

class ApiRepository {
  final NetworkApiServices _apiService;

  ApiRepository({NetworkApiServices? apiService})
    : _apiService = apiService ?? NetworkApiServices();

  Future<List<ProductModel>> fetchProducts({int? limit, String? sort}) async {
    final query = <String, String>{
      if (limit != null && limit > 0) 'limit': '$limit',
      if (sort != null && (sort == 'asc' || sort == 'desc')) 'sort': sort,
    };
    final uri = Uri.parse(AppUrl.productsApi)
        .replace(queryParameters: query.isEmpty ? null : query);
    final response = await _apiService.getApi(uri.toString());
    if (response is! List) {
      throw const DataParsingException(
        'Products response must be a JSON list.',
      );
    }
    return ProductModel.listFromJson(response);
  }

  Future<ProductModel> fetchProductById(int id) async {
    if (id <= 0) throw ArgumentError.value(id, 'id', 'Must be a positive ID.');
    final response = await _apiService.getApi(AppUrl.productApi(id));
    if (response is! Map) {
      throw const DataParsingException(
        'Product response must be a JSON object.',
      );
    }
    return ProductModel.fromJson(Map<String, dynamic>.from(response));
  }

  void close() => _apiService.close();
}
