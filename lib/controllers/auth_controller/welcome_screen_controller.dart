import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:shopping_app/res/routes/routes_name.dart';

class WelcomeScreenController extends GetxController {
  final PageController pageController = PageController();
  final RxInt currentPage = 0.obs;

  static const List<WelcomeSlide> slides = [
    WelcomeSlide(
      eyebrow: 'EVERYDAY STYLE, MADE SIMPLE',
      title: 'Find pieces\nthat feel like you.',
      description: 'Explore clothing and accessories picked to bring a little more confidence to every day.',
    ),
    WelcomeSlide(
      eyebrow: 'FRESH LOOKS, JUST FOR YOU',
      title: 'Meet your\nnew favorites.',
      description: 'Browse easy-to-wear styles, standout pieces, and accessories for every occasion.',
    ),
    WelcomeSlide(
      eyebrow: 'YOUR NEXT LOOK AWAITS',
      title: 'Make room\nfor something new.',
      description: 'Build a wardrobe you love with styles that fit your day and feel right for you.',
    ),
  ];

  bool get isLastPage => currentPage.value == slides.length - 1;

  void onPageChanged(int index) => currentPage.value = index;

  void goToPage(int index) {
    pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 320),
      curve: Curves.easeOutCubic,
    );
  }

  void next() {
    if (isLastPage) {
      Get.offNamed(RoutesName.productListScreen);
      return;
    }
    goToPage(currentPage.value + 1);
  }

  void skip() => goToPage(slides.length - 1);

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }
}

class WelcomeSlide {
  final String eyebrow;
  final String title;
  final String description;

  const WelcomeSlide({
    required this.eyebrow,
    required this.title,
    required this.description,
  });
}
