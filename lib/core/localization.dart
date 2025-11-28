import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:souq_elbalad/servcis/myservcis.dart';

class Changelanguage extends GetxController {
  Locale? language;
  Myservcis myservcis = Get.find();
  changelanguage(String langcode) {
    Locale locale = Locale(langcode);
    myservcis.sharedPreferences.setString("lang", langcode);
    Get.updateLocale(locale);
  }

  @override
  void onInit() {
    String? sherdpref = myservcis.sharedPreferences.getString("lang");
    if (sherdpref == "ar") {
      language = const Locale("ar");
    } else if (sherdpref == "en") {
      language = const Locale("ar");
    } else {
      language = const Locale("ar");
    //  language = Locale(Get.deviceLocale!.languageCode);
      //language=language = const Locale("ar");
    }
    super.onInit();
  }
}
