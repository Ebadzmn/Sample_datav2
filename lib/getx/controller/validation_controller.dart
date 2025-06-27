import 'package:get/get.dart';

class ValidationController extends GetxController {
  var email = ''.obs;
  var password = ''.obs;

  var emailError = ''.obs;
  var passwordError = ''.obs;

  void validEmail(String value) {
    email.value = value;
    if (!value.contains('@')) {
      emailError.value = 'Invalid Email';
    } else {
      emailError.value = '';
    }
  }

  void validPassword(String value) {
    password.value = value;

    if (value.length < 6) {
      passwordError.value = 'Password must be 6 lettar';
    } else {
      passwordError.value = '';
    }
  }

  bool get isValid {
    return emailError.value == '' && passwordError.value == '';
  }
}
