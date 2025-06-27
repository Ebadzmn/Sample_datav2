import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_application_1/designData/controller/pagecontroller.dart';
import 'package:get/get.dart';

class Notespage extends StatelessWidget {
  Notespage({super.key});
  final Page1controller controller = Get.find();
  final TextEditingController textEditingController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final int cardId = Get.arguments;
    return Scaffold(
      body: SafeArea(
          child: Column(
        children: [
          TextField(
            controller: textEditingController,
            decoration: InputDecoration(labelText: 'Enter Your Note'),
          ),
          ElevatedButton(
              onPressed: () {
                if (textEditingController.text.isNotEmpty) {
                  controller.setSucessState(cardId, true);
                  Get.back();
                } else {
                  Get.snackbar('error', 'Please create a note');
                }
              },
              child: Text('Submit'))
        ],
      )),
    );
  }
}
