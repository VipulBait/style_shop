import 'package:material_ui/material_ui.dart';
// Flutter app bars use the MaterialLocalizations supplied by GetX.
// ignore: deprecated_member_use
import 'package:flutter/material.dart' as flutter;
import 'package:flutter/services.dart' as services;
import 'package:get/get.dart';
import 'package:shopping_app/controllers/app_controller/product_list_controller.dart';
import 'package:shopping_app/models/product_model.dart';
import 'package:shopping_app/res/colors/app_color.dart';
import 'package:shopping_app/res/common_style/common_text_style.dart';
import 'package:shopping_app/res/routes/routes_name.dart';
import 'package:shopping_app/widgets/common_widgets/common_button.dart';
import 'package:shopping_app/widgets/common_widgets/common_network_image.dart';
import 'package:shopping_app/widgets/common_widgets/common_text.dart';

class CartScreen extends GetView<ProductListController> {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return flutter.Scaffold(
      backgroundColor: AppColor.appBackground,
      appBar: flutter.AppBar(
        title: const Text('Your cart'),
        backgroundColor: AppColor.primary,
        foregroundColor: AppColor.textColorWhite,
        elevation: 0,
        systemOverlayStyle: services.SystemUiOverlayStyle.light.copyWith(
          statusBarColor: AppColor.primary,
        ),
      ),
      body: Obx(() {
        final items = controller.cartProducts;
        if (items.isEmpty) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(28),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.shopping_bag_outlined,
                    size: 60,
                    color: AppColor.primary,
                  ),
                  const SizedBox(height: 14),
                  CommonText(
                    title: 'Your cart is empty',
                    style: AppTextStyles.boldHeading(fontSize: 20),
                    align: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  CommonText(
                    title: 'Add something you love and it will show up here.',
                    style: AppTextStyles.regularHeading(fontSize: 14),
                    align: TextAlign.center,
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: 190,
                    child: CommonButton(
                      text: 'Continue shopping',
                      leftIcon: Icons.arrow_back_rounded,
                      leftIconColor: Colors.white,
                      onPressed: Get.back,
                    ),
                  ),
                ],
              ),
            ),
          );
        }

        return Column(
          children: [
            Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 900),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(18, 12, 18, 14),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CommonText(
                              title: 'Your picks',
                              style: AppTextStyles.boldHeading(
                                fontSize: 20,
                                color: AppColor.textColorBlack,
                              ),
                            ),
                            const SizedBox(height: 3),
                            CommonText(
                              title: 'A good look is just a few steps away.',
                              style: AppTextStyles.regularHeading(fontSize: 12),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: AppColor.secondary,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: CommonText(
                          title: '${controller.totalCartItems} items',
                          style: AppTextStyles.semiBoldHeading(
                            fontSize: 12,
                            color: AppColor.primary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                itemCount: items.length,
                separatorBuilder: (_, _) => const SizedBox(height: 10),
                itemBuilder: (context, index) => Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 900),
                    child: _CartItem(
                      product: items[index],
                      controller: controller,
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      }),
      bottomNavigationBar: Obx(() {
        if (controller.totalCartItems == 0) return const SizedBox.shrink();
        final buttonWidth = MediaQuery.sizeOf(context).width < 360
            ? 140.0
            : 168.0;
        return SafeArea(
          top: false,
          child: flutter.Material(
            color: Colors.white,
            elevation: 10,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(18, 12, 18, 12),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CommonText(
                          title: 'Subtotal',
                          style: AppTextStyles.mediumHeading(fontSize: 13),
                        ),
                        const SizedBox(height: 2),
                        CommonText(
                          title: '\$${controller.cartTotal.toStringAsFixed(2)}',
                          style: AppTextStyles.boldHeading(
                            fontSize: 18,
                            color: AppColor.textColorBlack,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 10),
                  SizedBox(
                    width: buttonWidth,
                    child: CommonButton(
                      text: 'Checkout',
                      onPressed: () => Get.toNamed(RoutesName.checkoutScreen),
                      height: 48,
                      borderRadius: 14,
                      fontSize: 13,
                      leftIcon: Icons.lock_outline_rounded,
                      leftIconColor: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      }),
    );
  }
}

class _CartItem extends StatelessWidget {
  final ProductModel product;
  final ProductListController controller;

  const _CartItem({required this.product, required this.controller});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final compact = constraints.maxWidth < 370;
        final imageSize = compact ? 72.0 : 84.0;
        return Container(
          height: compact ? 104 : 112,
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(17),
            border: Border.all(color: const Color(0xFFECEFED)),
            boxShadow: [
              BoxShadow(
                color: AppColor.primary.withValues(alpha: 0.035),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Container(
                  width: imageSize,
                  height: imageSize,
                  color: AppColor.appBackgroundTwo,
                  padding: const EdgeInsets.all(6),
                  child: CommonNetworkImage(
                    imageUrl: product.image,
                    showShimmerWhileLoading: false,
                  ),
                ),
              ),
              SizedBox(width: compact ? 9 : 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CommonText(
                      title: product.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.semiBoldHeading(
                        fontSize: 13,
                        color: AppColor.textColorBlack,
                      ),
                    ),
                    const SizedBox(height: 5),
                    CommonText(
                      title: '\$${product.price.toStringAsFixed(2)}',
                      style: AppTextStyles.boldHeading(
                        fontSize: 13,
                        color: AppColor.primary,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 6),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _QuantityAction(
                    onPressed: () => controller.removeOne(product),
                    icon: Icons.remove,
                  ),
                  Obx(
                    () => Text(
                      '${controller.quantityFor(product)}',
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ),
                  _QuantityAction(
                    onPressed: () => controller.add(product),
                    icon: Icons.add,
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

class _QuantityAction extends StatelessWidget {
  final IconData icon;
  final VoidCallback onPressed;

  const _QuantityAction({required this.icon, required this.onPressed});

  @override
  Widget build(BuildContext context) => Material(
    color: AppColor.secondary,
    shape: const CircleBorder(),
    child: InkWell(
      onTap: onPressed,
      customBorder: const CircleBorder(),
      child: SizedBox(
        width: 30,
        height: 30,
        child: Icon(icon, size: 16, color: AppColor.primary),
      ),
    ),
  );
}
