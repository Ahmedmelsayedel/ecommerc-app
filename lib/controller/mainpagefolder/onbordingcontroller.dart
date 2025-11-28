import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:souq_elbalad/class/onbordingmodel.dart';
import 'package:souq_elbalad/class/pagename.dart';
import 'package:souq_elbalad/servcis/myservcis.dart';


class Onbordingcontroller extends GetxController {
  Myservcis myservcis = Get.find();

  int curenpage = 0;
  late PageController pageController;
  next() {
    curenpage++;
    if (curenpage > onbordingmodel.length - 1) {
      myservcis.sharedPreferences.setString("bording", "done");
      Get.offAllNamed(Pagename.login);
    } else {
      pageController.animateToPage(curenpage,
          duration: const Duration(milliseconds: 1000),
          curve: Curves.easeInOut);
    }
  }

  pagenext(int index) {
    curenpage = index;
    update();
  }

  @override
  void onInit() {
    pageController = PageController();
    super.onInit();
  }
}
