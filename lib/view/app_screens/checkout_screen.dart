// Use Flutter's app bar and scaffold to match GetX's localization widgets.
// ignore: deprecated_member_use
import 'package:flutter/material.dart' as flutter;
import 'package:flutter/services.dart' as services;
import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shopping_app/controllers/app_controller/checkout_controller.dart';
import 'package:shopping_app/controllers/app_controller/product_list_controller.dart';
import 'package:shopping_app/res/colors/app_color.dart';
import 'package:shopping_app/res/common_style/common_text_style.dart';
import 'package:shopping_app/widgets/common_widgets/common_button.dart';
import 'package:shopping_app/widgets/common_widgets/common_text.dart';
import 'package:shopping_app/widgets/common_widgets/common_text_field.dart';

class CheckoutScreen extends GetView<CheckoutController> {
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = Get.find<ProductListController>();
    final wideLayout = MediaQuery.sizeOf(context).width >= 700;
    return flutter.Scaffold(
      backgroundColor: AppColor.appBackground,
      appBar: flutter.AppBar(
        title: const Text('Checkout'),
        backgroundColor: AppColor.primary,
        foregroundColor: AppColor.textColorWhite,
        elevation: 0,
        systemOverlayStyle: services.SystemUiOverlayStyle.light.copyWith(
          statusBarColor: AppColor.primary,
        ),
      ),
      body: SingleChildScrollView(
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        padding: const EdgeInsets.fromLTRB(18, 18, 18, 30),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 680),
            child: Form(
              key: controller.formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: AppColor.secondary,
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 44,
                          height: 44,
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.local_shipping_outlined,
                            color: AppColor.primary,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CommonText(
                                title: 'Secure checkout',
                                style: AppTextStyles.semiBoldHeading(
                                  fontSize: 15,
                                  color: AppColor.textColorBlack,
                                ),
                              ),
                              const SizedBox(height: 3),
                              CommonText(
                                title: 'No payment will be collected.',
                                style: AppTextStyles.regularHeading(
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  Container(
                    padding: EdgeInsets.all(wideLayout ? 20 : 16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: const Color(0xFFECEFED)),
                      boxShadow: [
                        BoxShadow(
                          color: AppColor.primary.withValues(alpha: 0.035),
                          blurRadius: 14,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CommonText(
                          title: 'Delivery details',
                          style: AppTextStyles.boldHeading(
                            fontSize: 18,
                            color: AppColor.textColorBlack,
                          ),
                        ),
                        const SizedBox(height: 16),
                        if (wideLayout)
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(child: _nameField()),
                              const SizedBox(width: 14),
                              Expanded(child: _emailField()),
                            ],
                          )
                        else ...[
                          _nameField(),
                          const SizedBox(height: 14),
                          _emailField(),
                        ],
                        const SizedBox(height: 14),
                        _CheckoutField(
                          label: 'Phone number',
                          hint: 'Enter your phone number',
                          controller: controller.phoneController,
                          icon: Icons.phone_outlined,
                          keyboardType: TextInputType.phone,
                          validator: controller.validatePhone,
                          maxLength: 15,
                          inputFormatters: [
                            services.FilteringTextInputFormatter.digitsOnly,
                          ],
                        ),
                        const SizedBox(height: 14),
                        _CheckoutField(
                          label: 'Delivery address',
                          hint: 'Street, city, postal code',
                          controller: controller.addressController,
                          icon: Icons.location_on_outlined,
                          validator: controller.validateAddress,
                          maxLines: 3,
                          maxLength: 240,
                        ),
                        const SizedBox(height: 10),
                        Obx(
                          () => SizedBox(
                            width: double.infinity,
                            child: OutlinedButton.icon(
                              onPressed: controller.isLoadingLocation.value
                                  ? null
                                  : controller.useCurrentLocation,
                              icon: controller.isLoadingLocation.value
                                  ? const SizedBox(
                                      width: 18,
                                      height: 18,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                        color: AppColor.primary,
                                      ),
                                    )
                                  : const Icon(Icons.my_location_rounded),
                              label: Text(
                                controller.isLoadingLocation.value
                                    ? 'Getting current location…'
                                    : 'Use current location',
                              ),
                              style: OutlinedButton.styleFrom(
                                foregroundColor: AppColor.primary,
                                side: const BorderSide(color: AppColor.primary),
                                padding: const EdgeInsets.symmetric(
                                  vertical: 13,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(13),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  CommonText(
                    title: 'Order summary',
                    style: AppTextStyles.boldHeading(
                      fontSize: 17,
                      color: AppColor.textColorBlack,
                    ),
                  ),
                  const SizedBox(height: 10),
                  _OrderSummary(cart: cart),
                  const SizedBox(height: 18),
                  Obx(
                    () => CommonButton(
                      text: 'Place order',
                      onPressed: controller.placeMockOrder,
                      isLoading: controller.isPlacingOrder.value,
                      height: 54,
                      borderRadius: 16,
                      fontSize: 15,
                      leftIcon: Icons.lock_outline_rounded,
                      leftIconColor: AppColor.textColorWhite,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Center(
                    child: CommonText(
                      title: 'Checkout — no payment will be collected.',
                      align: TextAlign.center,
                      style: AppTextStyles.regularHeading(fontSize: 11),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _CheckoutField extends StatelessWidget {
  final String label;
  final String hint;
  final TextEditingController controller;
  final IconData icon;
  final TextInputType keyboardType;
  final String? Function(String?) validator;
  final int maxLines;
  final int? maxLength;
  final TextCapitalization textCapitalization;
  final List<services.TextInputFormatter>? inputFormatters;

  const _CheckoutField({
    required this.label,
    required this.hint,
    required this.controller,
    required this.icon,
    required this.validator,
    this.keyboardType = TextInputType.text,
    this.maxLines = 1,
    this.maxLength,
    this.textCapitalization = TextCapitalization.none,
    this.inputFormatters,
  });

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      CommonText(
        title: label,
        style: AppTextStyles.mediumHeading(
          fontSize: 13,
          color: AppColor.textColorBlack,
        ),
      ),
      const SizedBox(height: 7),
      CommonTextField(
        hint: hint,
        controller: controller,
        keyboardType: keyboardType,
        maxLines: maxLines,
        maxLength: maxLength,
        fillColor: Colors.white,
        borderRadius: 13,
        padding: 14,
        prefixIcon: Icon(icon, color: AppColor.textColorLabel, size: 20),
        validator: validator,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        textCapitalization: textCapitalization,
        inputFormatters: inputFormatters,
      ),
    ],
  );
}

Widget _nameField() => _CheckoutField(
  label: 'Full name',
  hint: 'Enter your name',
  controller: Get.find<CheckoutController>().nameController,
  icon: Icons.person_outline_rounded,
  validator: Get.find<CheckoutController>().validateName,
  textCapitalization: TextCapitalization.words,
  maxLength: 80,
);

Widget _emailField() => _CheckoutField(
  label: 'Email address',
  hint: 'name@example.com',
  controller: Get.find<CheckoutController>().emailController,
  icon: Icons.mail_outline_rounded,
  keyboardType: TextInputType.emailAddress,
  validator: Get.find<CheckoutController>().validateEmail,
  maxLength: 254,
);

class _OrderSummary extends StatelessWidget {
  final ProductListController cart;

  const _OrderSummary({required this.cart});

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: const Color(0xFFECEFED)),
    ),
    child: Row(
      children: [
        const Icon(Icons.shopping_bag_outlined, color: AppColor.primary),
        const SizedBox(width: 10),
        Expanded(
          child: CommonText(
            title: '${cart.totalCartItems} items in your order',
            style: AppTextStyles.mediumHeading(fontSize: 13),
          ),
        ),
        CommonText(
          title: '\$${cart.cartTotal.toStringAsFixed(2)}',
          style: AppTextStyles.boldHeading(
            fontSize: 16,
            color: AppColor.textColorBlack,
          ),
        ),
      ],
    ),
  );
}
