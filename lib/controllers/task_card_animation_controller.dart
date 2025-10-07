import 'package:get/get.dart';

class TaskCardAnimationController extends GetxController {
  var isHovered = false.obs;

  void setHover(bool value) {
    isHovered.value = value;
  }
}
