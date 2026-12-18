import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shopping_app/controllers/auth_controller/welcome_screen_controller.dart';
import 'package:shopping_app/res/colors/app_color.dart';
import 'package:shopping_app/res/common_style/common_text_style.dart';
import 'package:shopping_app/widgets/common_widgets/common_button.dart';
import 'package:shopping_app/widgets/common_widgets/common_text.dart';

class WelcomeScreen extends GetView<WelcomeScreenController> {
  const WelcomeScreen({super.key});

  static const Color _ink = AppColor.textColorBlack;
  static const Color _green = AppColor.primary;
  static const Color _coral = AppColor.renewNudgeColor;

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: AppColor.primary,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: AppColor.appBackground,
        appBar: AppBar(
          backgroundColor: AppColor.primary,
          foregroundColor: AppColor.textColorWhite,
          elevation: 0,
          systemOverlayStyle: SystemUiOverlayStyle.light.copyWith(
            statusBarColor: AppColor.primary,
          ),
          title: Row(
            children: [
              Container(
                width: 30,
                height: 30,
                padding: const EdgeInsets.all(6),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: Image.asset('assets/branding/shopping_bag_logo.png'),
              ),
              const SizedBox(width: 10),
              const Flexible(
                child: Text(
                  'Style Shop',
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                ),
              ),
            ],
          ),
          actions: [
            Obx(
              () => controller.isLastPage
                  ? const SizedBox(width: 16)
                  : TextButton(
                      onPressed: controller.skip,
                      child: const Text(
                        'Skip',
                        style: TextStyle(
                          color: AppColor.textColorWhite,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
            ),
          ],
        ),
        body: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: ScrollConfiguration(
                  behavior: const _NoEdgeEffectBehavior(),
                  child: PageView.builder(
                    controller: controller.pageController,
                    physics: const ClampingScrollPhysics(),
                    itemCount: WelcomeScreenController.slides.length,
                    onPageChanged: controller.onPageChanged,
                    itemBuilder: (context, index) => _WelcomePage(
                      slide: WelcomeScreenController.slides[index],
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(28, 0, 28, 28),
                child: Column(
                  children: [
                    Obx(
                      () => Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(
                          WelcomeScreenController.slides.length,
                          (index) => AnimatedContainer(
                            duration: const Duration(milliseconds: 220),
                            margin: const EdgeInsets.symmetric(horizontal: 4),
                            width: controller.currentPage.value == index
                                ? 24
                                : 7,
                            height: 7,
                            decoration: BoxDecoration(
                              color: controller.currentPage.value == index
                                  ? _green
                                  : _green.withValues(alpha: 0.22),
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    Obx(
                      () => CommonButton(
                        text: controller.isLastPage
                            ? 'Explore styles'
                            : 'Continue',
                        onPressed: controller.next,
                        fontSize: 16,
                        leftIcon: Icons.shopping_bag_outlined,
                        leftIconColor: AppColor.textColorWhite,
                      ),
                    ),
                    const SizedBox(height: 14),
                    CommonText(
                      title: 'YOUR STYLE. YOUR WAY.',
                      style: AppTextStyles.boldHeading(
                        fontSize: 10,
                        color: AppColor.textColorLabel,
                      ).copyWith(letterSpacing: 1.7),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NoEdgeEffectBehavior extends ScrollBehavior {
  const _NoEdgeEffectBehavior();

  @override
  Widget buildOverscrollIndicator(
    BuildContext context,
    Widget child,
    ScrollableDetails details,
  ) => child;
}

class _WelcomePage extends StatelessWidget {
  final WelcomeSlide slide;

  const _WelcomePage({required this.slide});

  static const Color _ink = WelcomeScreen._ink;
  static const Color _green = WelcomeScreen._green;
  static const Color _coral = WelcomeScreen._coral;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final compact = constraints.maxHeight < 520;
        return SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(height: compact ? 10 : 28),
                  Stack(
                    alignment: Alignment.center,
                    clipBehavior: Clip.none,
                    children: [
                      Container(
                        width: compact ? 214 : 260,
                        height: compact ? 214 : 260,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white.withValues(alpha: 0.66),
                        ),
                      ),
                      Container(
                        width: compact ? 178 : 216,
                        height: compact ? 178 : 216,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Color(0xFFFFE2B7),
                        ),
                      ),
                      Image.asset(
                        'assets/branding/shopping_bag_logo.png',
                        width: compact ? 156 : 190,
                        height: compact ? 156 : 190,
                      ),
                      Positioned(
                        right: 8,
                        top: compact ? 20 : 32,
                        child: const Icon(
                          Icons.auto_awesome_rounded,
                          color: _coral,
                          size: 29,
                        ),
                      ),
                      Positioned(
                        left: 5,
                        bottom: compact ? 23 : 35,
                        child: Container(
                          width: 42,
                          height: 42,
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.favorite_rounded,
                            color: _coral,
                            size: 20,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: compact ? 22 : 34),
                  CommonText(
                    title: slide.eyebrow,
                    align: TextAlign.center,
                    style: AppTextStyles.boldHeading(
                      fontSize: 11,
                      color: _green,
                    ).copyWith(letterSpacing: 2),
                  ),
                  const SizedBox(height: 12),
                  CommonText(
                    title: slide.title,
                    align: TextAlign.center,
                    style: AppTextStyles.mainHeading(
                      fontSize: compact ? 26 : 32,
                      color: _ink,
                      fontWeight: FontWeight.w800,
                    ).copyWith(height: 1.08, letterSpacing: -1.2),
                  ),
                  const SizedBox(height: 13),
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 330),
                    child: CommonText(
                      title: slide.description,
                      align: TextAlign.center,
                      style: AppTextStyles.regularHeading(
                        fontSize: 15,
                        color: AppColor.textColorLabel,
                      ).copyWith(height: 1.55),
                    ),
                  ),
                  SizedBox(height: compact ? 16 : 28),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
