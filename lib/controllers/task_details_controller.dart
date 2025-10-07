import 'package:get/get.dart';

class TaskDetailsController extends GetxController {
  var isCompleted = false.obs;
  void toggleCompleted() {
    isCompleted.value = !isCompleted.value;
  }
}
