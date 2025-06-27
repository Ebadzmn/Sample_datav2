import 'package:flutter/material.dart';
import 'package:flutter_application_1/getx/controller/list_controller.dart';
import 'package:get/get.dart';

class ListScreen extends StatelessWidget {
  ListScreen({super.key});

  final ListController _listController = Get.put(ListController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Obx(() => Expanded(
                child: ListView.builder(
                    itemCount: _listController.items.length,
                    itemBuilder: (context, index) {
                      return ListTile(
                        title: Text(_listController.items[index]),
                      );
                    }),
              )),
          ElevatedButton(
              onPressed: () {
                _listController
                    .addItem('Item ${_listController.items.length + 1}');
              },
              child: const Text('AddItem'))
        ],
      ),
    );
  }
}
