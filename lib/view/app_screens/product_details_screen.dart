import 'package:material_ui/material_ui.dart';
// Use Flutter's app bar and scaffold to match GetX's localization widgets.
// ignore: deprecated_member_use
import 'package:flutter/material.dart' as flutter;
import 'package:flutter/services.dart' as services;
import 'package:get/get.dart';
import 'package:shopping_app/controllers/app_controller/product_list_controller.dart';
import 'package:shopping_app/models/product_model.dart';
import 'package:shopping_app/res/colors/app_color.dart';
import 'package:shopping_app/res/common_style/common_text_style.dart';
import 'package:shopping_app/widgets/common_widgets/common_button.dart';
import 'package:shopping_app/widgets/common_widgets/common_empty_state.dart';
import 'package:shopping_app/widgets/common_widgets/common_network_image.dart';
import 'package:shopping_app/widgets/common_widgets/common_text.dart';

class ProductDetailsScreen extends GetView<ProductListController> {
  final ProductModel? product;

  const ProductDetailsScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final selectedProduct = product;
    return flutter.Scaffold(
      backgroundColor: AppColor.appBackground,
      appBar: flutter.AppBar(
        title: const Text('Product details'),
        backgroundColor: AppColor.primary,
        foregroundColor: AppColor.textColorWhite,
        elevation: 0,
        systemOverlayStyle: services.SystemUiOverlayStyle.light.copyWith(
          statusBarColor: AppColor.primary,
        ),
        actions: [
          Obx(
            () => flutter.IconButton(
              tooltip: 'Open cart',
              onPressed: () => Get.toNamed('/cart'),
              icon: flutter.Badge(
                isLabelVisible: controller.totalCartItems > 0,
                label: Text('${controller.totalCartItems}'),
                backgroundColor: AppColor.active,
                child: const Icon(Icons.shopping_cart_outlined),
              ),
            ),
          ),
        ],
      ),
      body: selectedProduct == null
          ? const CommonEmptyState(
              icon: Icons.inventory_2_outlined,
              title: 'Product not found',
              subtitle: 'Return to the shop and choose a product to view.',
              showAction: false,
            )
          : LayoutBuilder(
              builder: (context, constraints) {
                final isWide = constraints.maxWidth >= 720;
                final image = _ProductImage(product: selectedProduct);
                final details = _ProductInformation(product: selectedProduct);

                if (isWide) {
                  return SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(28, 22, 28, 32),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 1100),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(flex: 5, child: image),
                            const SizedBox(width: 36),
                            Expanded(flex: 6, child: details),
                          ],
                        ),
                      ),
                    ),
                  );
                }

                return SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(18, 12, 18, 28),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [image, const SizedBox(height: 22), details],
                  ),
                );
              },
            ),
      bottomNavigationBar: selectedProduct == null
          ? null
          : _DetailsBottomBar(product: selectedProduct, controller: controller),
    );
  }
}

class _ProductImage extends StatelessWidget {
  final ProductModel product;

  const _ProductImage({required this.product});

  @override
  Widget build(BuildContext context) => Center(
    child: ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 540),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final compact = constraints.maxWidth < 380;
          return AspectRatio(
            aspectRatio: compact ? 1.12 : 1,
            child: Container(
              padding: EdgeInsets.all(compact ? 16 : 22),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: const Color(0xFFECEFED)),
                boxShadow: [
                  BoxShadow(
                    color: AppColor.primary.withValues(alpha: 0.045),
                    blurRadius: 18,
                    offset: const Offset(0, 7),
                  ),
                ],
              ),
              child: CommonNetworkImage(
                imageUrl: product.image,
                fit: BoxFit.contain,
                showShimmerWhileLoading: true,
              ),
            ),
          );
        },
      ),
    ),
  );
}

class _ProductInformation extends StatelessWidget {
  final ProductModel product;

  const _ProductInformation({required this.product});

  @override
  Widget build(BuildContext context) {
    final compact = MediaQuery.sizeOf(context).width < 380;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
          decoration: BoxDecoration(
            color: AppColor.secondary,
            borderRadius: BorderRadius.circular(20),
          ),
          child: CommonText(
            title: product.category.toUpperCase(),
            style: AppTextStyles.boldHeading(
              fontSize: 9,
              color: AppColor.primary,
            ).copyWith(letterSpacing: 0.8),
          ),
        ),
        const SizedBox(height: 11),
        CommonText(
          title: product.title,
          style: AppTextStyles.mainHeading(
            fontSize: compact ? 21 : 24,
            fontWeight: FontWeight.w700,
            color: AppColor.textColorBlack,
          ).copyWith(height: 1.15),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            const Icon(Icons.star_rounded, color: AppColor.fatColor, size: 18),
            const SizedBox(width: 4),
            Text(
              product.rating.rate.toStringAsFixed(1),
              style: const TextStyle(
                color: AppColor.textColorBlack,
                fontWeight: FontWeight.w700,
                fontSize: 13,
              ),
            ),
            const SizedBox(width: 6),
            Text(
              '(${product.rating.count} reviews)',
              style: const TextStyle(
                color: AppColor.textColorLabel,
                fontSize: 12,
              ),
            ),
          ],
        ),
        const SizedBox(height: 18),
        CommonText(
          title: 'Details',
          style: AppTextStyles.semiBoldHeading(
            fontSize: 15,
            color: AppColor.textColorBlack,
          ),
        ),
        const SizedBox(height: 6),
        CommonText(
          title: product.description.isEmpty
              ? 'No description is available for this item.'
              : product.description,
          style: AppTextStyles.regularHeading(fontSize: 13)
              .copyWith(height: 1.55),
        ),
      ],
    );
  }
}

class _DetailsBottomBar extends StatelessWidget {
  final ProductModel product;
  final ProductListController controller;

  const _DetailsBottomBar({required this.product, required this.controller});

  @override
  Widget build(BuildContext context) => SafeArea(
    top: false,
    child: Container(
      padding: const EdgeInsets.fromLTRB(18, 12, 18, 14),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.07),
            blurRadius: 14,
            offset: const Offset(0, -3),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Price',
                  style: TextStyle(
                    color: AppColor.textColorLabel,
                    fontSize: 11,
                  ),
                ),
                const SizedBox(height: 3),
                CommonText(
                  title: '\$${product.price.toStringAsFixed(2)}',
                  style: AppTextStyles.boldHeading(
                    fontSize: 18,
                    color: AppColor.textColorBlack,
                  ),
                ),
              ],
            ),
          ),
          Obx(() {
            final quantity = controller.quantityFor(product);
            if (quantity == 0) {
              return LayoutBuilder(
                builder: (context, constraints) {
                  final buttonWidth = (constraints.maxWidth * 0.48)
                      .clamp(132.0, 180.0)
                      .toDouble();
                  return SizedBox(
                    width: buttonWidth,
                    child: CommonButton(
                      text: 'Add to cart',
                      leftIcon: Icons.shopping_bag_outlined,
                      leftIconColor: AppColor.textColorWhite,
                      onPressed: () => controller.add(product),
                      height: 48,
                      borderRadius: 14,
                      fontSize: 14,
                    ),
                  );
                },
              );
            }

            return Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _QuantityButton(
                  icon: Icons.remove,
                  onTap: () => controller.removeOne(product),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 13),
                  child: Text(
                    '$quantity',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                _QuantityButton(
                  icon: Icons.add,
                  onTap: () => controller.add(product),
                ),
              ],
            );
          }),
        ],
      ),
    ),
  );
}

class _QuantityButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _QuantityButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) => Material(
    color: AppColor.secondary,
    shape: const CircleBorder(),
    child: InkWell(
      customBorder: const CircleBorder(),
      onTap: onTap,
      child: SizedBox(
        width: 40,
        height: 40,
        child: Icon(icon, size: 20, color: AppColor.primary),
      ),
    ),
  );
}
