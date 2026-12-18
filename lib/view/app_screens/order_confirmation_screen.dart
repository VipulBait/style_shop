// Use Flutter's app bar and scaffold to match GetX's localization widgets.
// ignore: deprecated_member_use
import 'package:flutter/material.dart' as flutter;
import 'package:flutter/services.dart' as services;
import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shopping_app/res/colors/app_color.dart';
import 'package:shopping_app/res/common_style/common_text_style.dart';
import 'package:shopping_app/res/routes/routes_name.dart';
import 'package:shopping_app/widgets/common_widgets/common_button.dart';
import 'package:shopping_app/widgets/common_widgets/common_text.dart';

class OrderConfirmationScreen extends StatelessWidget {
  final String orderNumber;
  final String customerName;
  final String email;
  final double total;
  final int itemCount;

  const OrderConfirmationScreen({
    super.key,
    required this.orderNumber,
    required this.customerName,
    required this.email,
    required this.total,
    required this.itemCount,
  });

  @override
  Widget build(BuildContext context) => flutter.Scaffold(
    backgroundColor: AppColor.appBackground,
    appBar: flutter.AppBar(
      title: const Text('Order confirmed'),
      backgroundColor: AppColor.primary,
      foregroundColor: AppColor.textColorWhite,
      elevation: 0,
      systemOverlayStyle: services.SystemUiOverlayStyle.light.copyWith(
        statusBarColor: AppColor.primary,
      ),
    ),
    body: Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 92,
                height: 92,
                decoration: const BoxDecoration(
                  color: AppColor.secondary,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.check_rounded,
                  color: AppColor.primary,
                  size: 52,
                ),
              ),
              const SizedBox(height: 20),
              CommonText(
                title: 'Thanks, $customerName!',
                align: TextAlign.center,
                style: AppTextStyles.boldHeading(
                  fontSize: 23,
                  color: AppColor.textColorBlack,
                ),
              ),
              const SizedBox(height: 8),
              CommonText(
                title: 'Your order has been placed successfully.',
                align: TextAlign.center,
                style: AppTextStyles.regularHeading(fontSize: 14),
              ),
              const SizedBox(height: 22),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: const Color(0xFFECEFED)),
                ),
                child: Column(
                  children: [
                    _ConfirmationLine(
                      label: 'Order number',
                      value: orderNumber,
                    ),
                    const Divider(height: 22),
                    _ConfirmationLine(
                      label: 'Confirmation sent to',
                      value: email,
                    ),
                    const Divider(height: 22),
                    _ConfirmationLine(label: 'Items', value: '$itemCount'),
                    const Divider(height: 22),
                    _ConfirmationLine(
                      label: 'Total',
                      value: '\$${total.toStringAsFixed(2)}',
                      emphasize: true,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 22),
              CommonButton(
                text: 'Continue shopping',
                onPressed: () => Get.offAllNamed(RoutesName.productListScreen),
                height: 52,
                borderRadius: 15,
                leftIcon: Icons.shopping_bag_outlined,
                leftIconColor: AppColor.textColorWhite,
              ),
              const SizedBox(height: 12),
              CommonText(
                title: 'This was a order. No payment was taken.',
                align: TextAlign.center,
                style: AppTextStyles.regularHeading(fontSize: 11),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

class _ConfirmationLine extends StatelessWidget {
  final String label;
  final String value;
  final bool emphasize;

  const _ConfirmationLine({
    required this.label,
    required this.value,
    this.emphasize = false,
  });

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Expanded(
        child: CommonText(
          title: label,
          style: AppTextStyles.regularHeading(fontSize: 12),
        ),
      ),
      const SizedBox(width: 10),
      Flexible(
        child: CommonText(
          title: value,
          align: TextAlign.right,
          style: AppTextStyles.semiBoldHeading(
            fontSize: emphasize ? 15 : 12,
            color: emphasize ? AppColor.primary : AppColor.textColorBlack,
          ),
        ),
      ),
    ],
  );
}
