import 'package:flutter/material.dart';
import 'package:flutter_application_1/getx/controller/counter_controller.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class CounterScreen extends StatelessWidget {
  CounterScreen({super.key});

  final CounterController counterController = Get.put(CounterController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            Obx(() => Text('Count : ${counterController.counter}')),
            Row(
              children: [
                ElevatedButton(
                    onPressed: () {
                      counterController.increament();
                    },
                    child: const Text('Increase')),
                ElevatedButton(
                    onPressed: () {
                      counterController.decreament();
                    },
                    child: const Text('Decreament'))
              ],
            )
          ],
        ),
      ),
    );
  }
}
