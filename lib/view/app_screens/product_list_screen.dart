import 'package:flutter/services.dart' as services;
import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart' as flutter;
import 'package:material_ui/material_ui.dart';
import 'package:shopping_app/controllers/app_controller/product_list_controller.dart';
import 'package:shopping_app/models/product_model.dart';
import 'package:shopping_app/res/colors/app_color.dart';
import 'package:shopping_app/res/common_style/common_text_style.dart';
import 'package:shopping_app/res/routes/routes_name.dart';
import 'package:shopping_app/widgets/common_widgets/common_button.dart';
import 'package:shopping_app/widgets/common_widgets/common_empty_state.dart';
import 'package:shopping_app/widgets/common_widgets/common_network_image.dart';
import 'package:shopping_app/widgets/common_widgets/common_shimmer_loader.dart';
import 'package:shopping_app/widgets/common_widgets/common_text.dart';
import 'package:shopping_app/widgets/common_widgets/common_text_field.dart';

class ProductListScreen extends GetView<ProductListController> {
  const ProductListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return flutter.Scaffold(
      backgroundColor: AppColor.appBackground,
      appBar: flutter.AppBar(
        backgroundColor: AppColor.primary,
        foregroundColor: AppColor.textColorWhite,
        elevation: 0,
        systemOverlayStyle: services.SystemUiOverlayStyle.light.copyWith(
          statusBarColor: AppColor.primary,
        ),
        title: const Text(
          'Style Shop',
          overflow: TextOverflow.ellipsis,
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
        ),
        actions: [
          Obx(
            () => flutter.IconButton(
              tooltip: 'Open cart',
              onPressed: () => Get.toNamed(RoutesName.cartScreen),
              icon: flutter.Badge(
                isLabelVisible: controller.totalCartItems > 0,
                label: Text('${controller.totalCartItems}'),
                backgroundColor: AppColor.active,
                child: const Icon(Icons.shopping_cart_outlined),
              ),
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value && controller.products.isEmpty) {
          return const _ProductGridShimmer();
        }
        if (controller.errorMessage.isNotEmpty && controller.products.isEmpty) {
          return CommonEmptyState(
            icon: Icons.wifi_off_rounded,
            title: 'Could not load products',
            subtitle: controller.errorMessage.value,
            actionText: 'Try again',
            onClick: controller.fetchProducts,
          );
        }
        final visibleProducts = controller.visibleProducts;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 6, 16, 14),
              child: CommonTextField(
                hint: 'Search clothes and accessories',
                controller: controller.searchController,
                prefixIcon: const Icon(Icons.search_rounded),
                rightIcon: controller.searchQuery.value.isEmpty
                    ? null
                    : const Icon(Icons.close_rounded),
                onRightIconTap: controller.clearSearch,
                onChanged: controller.updateSearch,
                fillColor: AppColor.appBackgroundTwo,
                borderRadius: 14,
                padding: 14,
                maxLength: 100,
                inputFormatters: const [],
              ),
            ),
            if (visibleProducts.isEmpty)
              Expanded(
                child: CommonEmptyState(
                  icon: controller.searchQuery.value.isEmpty
                      ? Icons.inventory_2_outlined
                      : Icons.search_off_rounded,
                  title: controller.searchQuery.value.isEmpty
                      ? 'No products found'
                      : 'No matching items',
                  subtitle: controller.searchQuery.value.isEmpty
                      ? 'There are no products to show right now.'
                      : 'Try another search or clear your search.',
                  actionText: controller.searchQuery.value.isEmpty
                      ? 'Try again'
                      : 'Clear search',
                  onClick: controller.searchQuery.value.isEmpty
                      ? controller.fetchProducts
                      : controller.clearSearch,
                  showAction: true,
                ),
              )
            else
              Expanded(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final cardWidth = (constraints.maxWidth - 44) / 2;
                    final cardHeight = (cardWidth * 1.62)
                        .clamp(270.0, 340.0)
                        .toDouble();
                    return GridView.builder(
                      keyboardDismissBehavior:
                          ScrollViewKeyboardDismissBehavior.onDrag,
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 18),
                      itemCount: visibleProducts.length,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        mainAxisExtent: cardHeight,
                      ),
                      itemBuilder: (context, index) => _ProductCard(
                        product: visibleProducts[index],
                        controller: controller,
                      ),
                    );
                  },
                ),
              ),
          ],
        );
      }),
      bottomNavigationBar: Obx(
        () => controller.totalCartItems == 0
            ? const SizedBox.shrink()
            : _StickyCartBar(controller: controller),
      ),
    );
  }
}

class _ProductCard extends StatelessWidget {
  final ProductModel product;
  final ProductListController controller;

  const _ProductCard({required this.product, required this.controller});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () =>
          Get.toNamed(RoutesName.productDetailsScreen, arguments: product),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFECEFED)),
        ),
        clipBehavior: Clip.antiAlias,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 6,
                child: Container(
                  width: double.infinity,
                  color: AppColor.appBackgroundTwo,
                  padding: const EdgeInsets.all(12),
                  child: ClipRRect(
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(16),
                    ),
                    child: CommonNetworkImage(
                      imageUrl: product.image,
                      fit: BoxFit.contain,
                      showShimmerWhileLoading: true,
                    ),
                  ),
                ),
              ),
              Expanded(
                flex: 5,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(11, 9, 11, 9),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CommonText(
                        title: product.category.toUpperCase(),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.boldHeading(
                          fontSize: 9,
                          color: AppColor.primary,
                        ).copyWith(letterSpacing: 0.7),
                      ),
                      const SizedBox(height: 4),
                      Expanded(
                        child: CommonText(
                          title: product.title,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyles.mediumHeading(
                            fontSize: 12,
                            color: AppColor.textColorBlack,
                          ),
                        ),
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: CommonText(
                              title: '\$${product.price.toStringAsFixed(2)}',
                              maxLines: 1,
                              style: AppTextStyles.boldHeading(
                                fontSize: 14,
                                color: AppColor.textColorBlack,
                              ),
                            ),
                          ),
                          Obx(() {
                            final quantity = controller.quantityFor(product);
                            if (quantity == 0) {
                              return _RoundAction(
                                icon: Icons.add,
                                onPressed: () => controller.add(product),
                              );
                            }
                            return Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                _RoundAction(
                                  icon: Icons.remove,
                                  onPressed: () =>
                                      controller.removeOne(product),
                                ),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 5,
                                  ),
                                  child: Text(
                                    '$quantity',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                                _RoundAction(
                                  icon: Icons.add,
                                  onPressed: () => controller.add(product),
                                ),
                              ],
                            );
                          }),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RoundAction extends StatelessWidget {
  final IconData icon;
  final VoidCallback onPressed;

  const _RoundAction({required this.icon, required this.onPressed});

  @override
  Widget build(BuildContext context) => Material(
    color: AppColor.secondary,
    shape: const CircleBorder(),
    child: InkWell(
      customBorder: const CircleBorder(),
      onTap: onPressed,
      child: SizedBox(
        width: 30,
        height: 30,
        child: Icon(icon, size: 17, color: AppColor.primary),
      ),
    ),
  );
}

class _StickyCartBar extends StatelessWidget {
  final ProductListController controller;

  const _StickyCartBar({required this.controller});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Container(
        height: 82,
        padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.08),
              blurRadius: 14,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: Row(
          children: [
            Expanded(
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: controller.cartProducts.length,
                separatorBuilder: (_, _) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final product = controller.cartProducts[index];
                  return Container(
                    width: 58,
                    height: 58,
                    padding: const EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      color: AppColor.appBackground,
                      border: Border.all(color: const Color(0xFFECEFED)),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        CommonNetworkImage(
                          imageUrl: product.image,
                          fit: BoxFit.contain,
                          showShimmerWhileLoading: false,
                        ),
                        Positioned(
                          right: -5,
                          top: -5,
                          child: CircleAvatar(
                            radius: 10,
                            backgroundColor: AppColor.primary,
                            child: Text(
                              '${controller.quantityFor(product)}',
                              style: const TextStyle(
                                fontSize: 10,
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            const SizedBox(width: 10),
            SizedBox(
              width: 142,
              child: CommonButton(
                text: 'View cart · ${controller.totalCartItems}',
                height: 52,
                borderRadius: 14,
                fontSize: 13,
                leftIcon: Icons.shopping_cart_outlined,
                leftIconColor: Colors.white,
                onPressed: () => Get.toNamed(RoutesName.cartScreen),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProductGridShimmer extends StatelessWidget {
  const _ProductGridShimmer();

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final cardWidth = (constraints.maxWidth - 44) / 2;
        final cardHeight = (cardWidth * 1.62).clamp(270.0, 340.0).toDouble();
        return GridView.builder(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 18),
          itemCount: 6,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            mainAxisExtent: cardHeight,
          ),
          itemBuilder: (context, index) => Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: Colors.white,
              border: Border.all(color: const Color(0xFFECEFED)),
            ),
            clipBehavior: Clip.antiAlias,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Expanded(
                  flex: 6,
                  child: CommonShimmerLoader(
                    height: double.infinity,
                    borderRadius: 0,
                  ),
                ),
                Expanded(
                  flex: 5,
                  child: Padding(
                    padding: const EdgeInsets.all(11),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const CommonShimmerLoader(
                          height: 9,
                          width: 64,
                          borderRadius: 6,
                        ),
                        const SizedBox(height: 10),
                        const CommonShimmerLoader(height: 12, borderRadius: 6),
                        const SizedBox(height: 7),
                        const CommonShimmerLoader(
                          height: 12,
                          width: 95,
                          borderRadius: 6,
                        ),
                        const Spacer(),
                        const CommonShimmerLoader(height: 28, borderRadius: 8),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
