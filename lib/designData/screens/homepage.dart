import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_application_1/designData/controller/pagecontroller.dart';
import 'package:get/get.dart';

class Homepage extends StatelessWidget {
  Homepage({super.key});

  final Page1controller controller = Get.put(Page1controller());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Row(
            children: [
              ElevatedButton(
                  onPressed: () => controller.setSelectedCard(1),
                  child: Text('Button 1')),
              ElevatedButton(
                  onPressed: () => controller.setSelectedCard(2),
                  child: Text('Button 2')),
              ElevatedButton(
                  onPressed: () => controller.setSelectedCard(3),
                  child: Text('Button 3')),
              ElevatedButton(
                  onPressed: () => controller.setSelectedCard(4),
                  child: Text('Button 4')),
            ],
          ),
          Expanded(
              child: Align(
            alignment: Alignment.bottomCenter,
            child: Obx(() {
              return GestureDetector(
                onTap: () {
                  if (controller.selectedCard.value != 0) {
                    Get.toNamed('/notes',
                        arguments: controller.selectedCard.value);
                  }
                },
                child: Container(
                  width: double.infinity,
                  height: 100,
                  decoration: BoxDecoration(
                      color: (controller.successState[
                                  controller.selectedCard.value] ??
                              false)
                          ? Colors.green
                          : Colors.grey,
                      borderRadius: BorderRadius.circular(20)),
                  child: Center(
                    child: Text(controller.selectedCard.value == 0
                        ? 'Selectd Button'
                        : 'Card ${controller.selectedCard.value}'),
                  ),
                ),
              );
            }),
          ))
        ],
      ),
    );
  }
}
