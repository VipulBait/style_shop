import 'package:material_ui/material_ui.dart';
// GetMaterialApp requires Flutter's ThemeData type; material_ui has its own.
// ignore: deprecated_member_use
import 'package:flutter/material.dart' as flutter;
import 'package:get/get.dart';
import 'package:shopping_app/controllers/auth_controller/welcome_screen_controller.dart';
import 'package:shopping_app/controllers/app_controller/product_list_controller.dart';
import 'package:shopping_app/controllers/app_controller/checkout_controller.dart';
import 'package:shopping_app/models/product_model.dart';
import 'package:shopping_app/res/routes/routes_name.dart';
import 'package:shopping_app/view/auth_screens/welcome_screen.dart';
import 'package:shopping_app/view/app_screens/product_list_screen.dart';
import 'package:shopping_app/view/app_screens/cart_screen.dart';
import 'package:shopping_app/view/app_screens/product_details_screen.dart';
import 'package:shopping_app/view/app_screens/checkout_screen.dart';
import 'package:shopping_app/view/app_screens/order_confirmation_screen.dart';
import 'package:shopping_app/res/colors/app_color.dart';
import 'package:shopping_app/services/location_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await LocationService.requestPermission();
  } catch (_) {
    // The shop remains usable if location permission is unavailable.
  }
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Style Shop',
      debugShowCheckedModeBanner: false,
      theme: flutter.ThemeData(
        fontFamily: 'Aptos',
        scaffoldBackgroundColor: AppColor.appBackground,
        colorScheme: flutter.ColorScheme.fromSeed(seedColor: AppColor.primary),
        useMaterial3: false,
      ),
      localizationsDelegates: [...GlobalMaterialLocalizations.delegates],
      initialRoute: RoutesName.welcomeScreen,
      getPages: [
        GetPage(
          name: RoutesName.welcomeScreen,
          page: () => const WelcomeScreen(),
          binding: BindingsBuilder(() {
            Get.lazyPut<WelcomeScreenController>(WelcomeScreenController.new);
          }),
        ),
        GetPage(
          name: RoutesName.productListScreen,
          page: () => const ProductListScreen(),
          binding: BindingsBuilder(() {
            if (!Get.isRegistered<ProductListController>()) {
              Get.put(ProductListController(), permanent: true);
            }
          }),
        ),
        GetPage(name: RoutesName.cartScreen, page: () => const CartScreen()),
        GetPage(
          name: RoutesName.productDetailsScreen,
          page: () => ProductDetailsScreen(
            product: Get.arguments is ProductModel
                ? Get.arguments as ProductModel
                : null,
          ),
        ),
        GetPage(
          name: RoutesName.checkoutScreen,
          page: () => const CheckoutScreen(),
          binding: BindingsBuilder(() {
            Get.lazyPut<CheckoutController>(CheckoutController.new);
          }),
        ),
        GetPage(
          name: RoutesName.orderConfirmationScreen,
          page: () {
            final args = Get.arguments;
            final data = args is Map ? args : const <String, dynamic>{};
            return OrderConfirmationScreen(
              orderNumber: data['orderNumber']?.toString() ?? '',
              customerName: data['customerName']?.toString() ?? 'Shopper',
              email: data['email']?.toString() ?? '',
              total: data['total'] is num
                  ? (data['total'] as num).toDouble()
                  : 0,
              itemCount: data['itemCount'] is num
                  ? (data['itemCount'] as num).toInt()
                  : 0,
            );
          },
        ),
      ],
    );
  }
}
