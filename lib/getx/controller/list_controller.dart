import 'package:get/get.dart';

class ListController extends GetxController {
  var items = <String>[].obs;

  void addItem(String newItem) {
    items.add(newItem);
  }
}
