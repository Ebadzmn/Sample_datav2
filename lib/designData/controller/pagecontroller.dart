import 'package:get/get.dart';

class Page1controller extends GetxController {
  var selectedCard = 0.obs;
  var successState = <int, bool>{1: false, 2: false, 3: false, 4: false}.obs;

  void setSelectedCard(int cardId) {
    selectedCard.value = cardId;
  }

  void setSucessState(int cardId, bool state) {
    successState[cardId] = state;
    successState.refresh();
  }
}
