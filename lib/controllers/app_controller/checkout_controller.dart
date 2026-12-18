import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shopping_app/controllers/app_controller/product_list_controller.dart';
import 'package:shopping_app/res/routes/routes_name.dart';
import 'package:shopping_app/services/location_service.dart';

class CheckoutController extends GetxController {
  final formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final addressController = TextEditingController();
  final RxBool isPlacingOrder = false.obs;
  final RxBool isLoadingLocation = false.obs;

  Future<void> useCurrentLocation() async {
    if (isLoadingLocation.value) return;
    isLoadingLocation.value = true;
    try {
      addressController.text = await LocationService.getCurrentAddress();
    } catch (error) {
      Get.snackbar(
        'Location unavailable',
        error.toString().replaceFirst('Exception: ', ''),
        snackPosition: SnackPosition.BOTTOM,
        margin: const EdgeInsets.all(16),
      );
    } finally {
      isLoadingLocation.value = false;
    }
  }

  String? validateName(String? value) {
    if ((value ?? '').trim().length < 2) return 'Enter your full name.';
    return null;
  }

  String? validateEmail(String? value) {
    final email = (value ?? '').trim();
    if (!RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$').hasMatch(email)) {
      return 'Enter a valid email address.';
    }
    return null;
  }

  String? validatePhone(String? value) {
    final digits = (value ?? '').replaceAll(RegExp(r'\D'), '');
    if (digits.length < 8 || digits.length > 15) {
      return 'Enter a phone number with 8–15 digits.';
    }
    return null;
  }

  String? validateAddress(String? value) {
    if ((value ?? '').trim().length < 5) {
      return 'Enter a delivery address.';
    }
    return null;
  }

  Future<void> placeMockOrder() async {
    if (isPlacingOrder.value) return;
    if (!(formKey.currentState?.validate() ?? false)) return;

    final productController = Get.find<ProductListController>();
    if (productController.totalCartItems == 0) {
      Get.back();
      return;
    }

    isPlacingOrder.value = true;
    await Future<void>.delayed(const Duration(milliseconds: 600));

    final orderNumber =
        'SS-${DateTime.now().millisecondsSinceEpoch.toString().substring(6)}';
    final customerName = nameController.text.trim();
    final email = emailController.text.trim();
    final total = productController.cartTotal;
    final itemCount = productController.totalCartItems;
    productController.clearCart();

    Get.offNamed(
      RoutesName.orderConfirmationScreen,
      arguments: {
        'orderNumber': orderNumber,
        'customerName': customerName,
        'email': email,
        'total': total,
        'itemCount': itemCount,
      },
    );
  }

  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    addressController.dispose();
    super.onClose();
  }
}
