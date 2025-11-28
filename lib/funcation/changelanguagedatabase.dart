import 'package:get/get.dart';
import 'package:souq_elbalad/servcis/myservcis.dart';



changelanguagedatabase(String codear, String codeen) {
  Myservcis myservcis = Get.find();
  String? lang = myservcis.sharedPreferences.getString("lang");
  if (lang != null) {
    if (lang == "ar") {
      return codear;
    } else {
      return codeen;
    }
  } else {
    return codear;
  }
}
