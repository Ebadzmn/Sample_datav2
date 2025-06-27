import 'package:get/get.dart';

class UiController extends GetxController {
  var selectedIndex = (0).obs;

  void selectIndex(int index) {
    if (selectedIndex.value == index) {
      selectedIndex.value = -1;
    } else {
      selectedIndex.value = index;
    }
  }
}
