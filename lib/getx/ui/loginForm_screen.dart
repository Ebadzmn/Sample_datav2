import 'package:flutter/material.dart';
import 'package:flutter_application_1/getx/controller/validation_controller.dart';
import 'package:get/get.dart';

class LoginformScreen extends StatelessWidget {
  LoginformScreen({super.key});

  final ValidationController validationController =
      Get.put(ValidationController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Obx(() => TextField(
                onChanged: validationController.validEmail,
                decoration: InputDecoration(
                    labelText: 'Email',
                    errorText: (validationController.emailError.value.isEmpty)
                        ? null
                        : validationController.emailError.value),
              )),
          SizedBox(
            height: 30,
          ),
          Obx(() => TextField(
                onChanged: validationController.validPassword,
                decoration: InputDecoration(
                    labelText: 'Password',
                    errorText:
                        (validationController.passwordError.value.isEmpty)
                            ? null
                            : validationController.passwordError.value),
              )),
          Obx(() => ElevatedButton(
              onPressed: validationController.isValid
                  ? () {
                      Get.snackbar('success', 'Login Sucess');
                    }
                  : null,
              child: Text('Submit')))
        ],
      ),
    );
  }
}
