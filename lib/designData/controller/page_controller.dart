import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Page1Controller extends GetxController {
  final pageController = PageController();
  var currentPage = 0.obs;

  void nextPage() {
    if (currentPage.value < 2) {
      currentPage.value++;
      pageController.animateToPage(currentPage.value,
          duration: Duration(milliseconds: 300), curve: Curves.bounceIn);
    }
  }

  void previousPage() {
    if (currentPage.value > 0) {
      currentPage.value--;
      pageController.animateToPage(currentPage.value,
          duration: Duration(milliseconds: 300), curve: Curves.bounceIn);
    }
  }

  void onPageChanged(int index) {
    currentPage.value = index;
  }
}
