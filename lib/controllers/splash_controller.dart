import 'dart:async';

import 'package:get/get.dart';

class SplashController extends GetxController {
  var opacity = 0.0.obs;
  @override
  void onInit() {
    super.onInit();
    Future.delayed(const Duration(milliseconds: 300), () {
      opacity.value = 1.0;
    });
    Timer(const Duration(seconds: 3), () {
      Get.offNamed('/home');
    });
  }
}
