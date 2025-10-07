import 'package:get/get.dart';

class TaskCardController extends GetxController {
  var isHovered = false.obs;
  var isSelected = false.obs;
  var elevation = 4.0.obs;

  void onHover(bool hover) {
    isHovered.value = hover;
    elevation.value = hover ? 12.0 : 4.0;
  }

  void toggleSelect() {
    isSelected.value = !isSelected.value;
  }
}
