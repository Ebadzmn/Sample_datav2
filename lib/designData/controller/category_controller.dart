import 'package:get/get.dart';

class CategoryController extends GetxController {
  var selectedIndex = 0.obs;

  final Categories = [
    'Earphone',
    'Buds',
    'Mobile',
    'Computer',
    'Tv',
    'KeyBoard'
  ];

  void changeCategory(int index) {
    selectedIndex.value = index;
  }
}
