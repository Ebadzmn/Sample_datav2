import 'package:flutter/material.dart';
import 'package:flutter_application_1/getx/controller/tabbar_controller.dart';
import 'package:flutter_application_1/getx/widget/tabbutton_widget.dart';
import 'package:get/get.dart';

class TabbarScreen extends StatelessWidget {
  TabbarScreen({super.key});
  final TabbarController tabbarController = Get.put(TabbarController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Row(
            children: [
              TabbuttonWidget(
                  title: 'Home', index: 0, controller: tabbarController),
              TabbuttonWidget(
                  title: 'Contract', index: 1, controller: tabbarController),
              TabbuttonWidget(
                  title: 'About Us', index: 2, controller: tabbarController),
            ],
          ),
        ],
      ),
    );
  }
}
