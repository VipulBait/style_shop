import 'package:get/get.dart';
import 'package:flutter/widgets.dart';
import 'package:shopping_app/data/app_exception.dart';
import 'package:shopping_app/models/product_model.dart';
import 'package:shopping_app/repository/api_repository.dart';

class ProductListController extends GetxController {
  final ApiRepository _repository;
  ProductListController({ApiRepository? repository})
    : _repository = repository ?? ApiRepository();

  final RxList<ProductModel> products = <ProductModel>[].obs;
  final TextEditingController searchController = TextEditingController();
  final RxString searchQuery = ''.obs;
  final RxMap<int, int> cartQuantities = <int, int>{}.obs;
  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;

  int quantityFor(ProductModel product) => cartQuantities[product.id] ?? 0;

  List<ProductModel> get visibleProducts {
    final query = searchQuery.value.trim().toLowerCase();
    if (query.isEmpty) return products;
    return products
        .where((product) {
          return product.title.toLowerCase().contains(query) ||
              product.category.toLowerCase().contains(query) ||
              product.description.toLowerCase().contains(query);
        })
        .toList(growable: false);
  }

  void updateSearch(String value) => searchQuery.value = value;

  void clearSearch() {
    searchController.clear();
    searchQuery.value = '';
  }

  List<ProductModel> get cartProducts => products
      .where((product) => (cartQuantities[product.id] ?? 0) > 0)
      .toList(growable: false);

  int get totalCartItems =>
      cartQuantities.values.fold(0, (sum, count) => sum + count);

  double get cartTotal => cartProducts.fold(
    0,
    (sum, product) => sum + product.price * quantityFor(product),
  );

  @override
  void onInit() {
    super.onInit();
    fetchProducts();
  }

  Future<void> fetchProducts() async {
    if (isLoading.value) return;
    isLoading.value = true;
    errorMessage.value = '';
    try {
      final result = await _repository.fetchProducts();
      products.assignAll(result);
    } on AppExceptions catch (error) {
      errorMessage.value = error.message;
    } catch (_) {
      errorMessage.value = 'Could not load products. Please try again.';
    } finally {
      isLoading.value = false;
    }
  }

  void add(ProductModel product) {
    cartQuantities[product.id] = quantityFor(product) + 1;
  }

  void removeOne(ProductModel product) {
    final current = quantityFor(product);
    if (current <= 1) {
      cartQuantities.remove(product.id);
    } else {
      cartQuantities[product.id] = current - 1;
    }
  }

  void clearCart() => cartQuantities.clear();

  @override
  void onClose() {
    searchController.dispose();
    _repository.close();
    super.onClose();
  }
}
