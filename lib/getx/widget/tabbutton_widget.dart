import 'package:flutter/material.dart';
import 'package:flutter_application_1/getx/controller/tabbar_controller.dart';
import 'package:get/get.dart';

class TabbuttonWidget extends StatelessWidget {
  TabbuttonWidget(
      {super.key,
      required this.title,
      required this.index,
      required this.controller});
  final String title;
  final int index;
  final TabbarController controller;
  @override
  Widget build(BuildContext context) {
    return Obx(() => TextButton(
          onPressed: () => controller.changeTab(index),
          child: Text(
            title,
            style: TextStyle(
              color: controller.selectedIndex.value == index
                  ? Colors.blue
                  : Colors.grey,
              fontWeight: controller.selectedIndex.value == index
                  ? FontWeight.bold
                  : FontWeight.normal,
            ),
          ),
        ));
  }
}
