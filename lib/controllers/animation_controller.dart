import 'package:get/get.dart';

class CustomAnimationController extends GetxController {
  final listItemOpacity = 0.3.obs;

  @override
  void onInit() {
    super.onInit();

    Future.delayed(const Duration(seconds: 4), () {
      listItemOpacity.value = 1.0;
    });
  }
}
