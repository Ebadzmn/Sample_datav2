import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_application_1/ui/ui_controller.dart';
import 'package:get/get.dart';

class UiScreen extends StatelessWidget {
  UiScreen({super.key});

  final UiController uiController = Get.put(UiController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child: Center(
        child: Container(
          height: 100,
          width: double.infinity,
          color: Colors.amber,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Stack(
              children: [
                Obx(
                  () => Row(
                      children: List.generate(4, (Index) {
                    bool isSelect = uiController.selectedIndex.value == Index;
                    return GestureDetector(
                      onTap: () {
                        uiController.selectedIndex(Index);
                      },
                      child: AnimatedContainer(
                        duration: Duration(milliseconds: 300),
                        height: 80,
                        width: isSelect ? 150 : 30,
                        margin: EdgeInsets.only(right: 10),
                        color: Index == 1 ? Colors.red : Colors.black,
                      ),
                    );
                  })),
                )
              ],
            ),
          ),
        ),
      )),
    );
  }
}
