import 'package:get/get.dart';

valdator(String val, int min, int max, String type) {
  if (type == "email") {
    if (val.isEmpty) {
      return "105".tr;
    }
    if (!GetUtils.isEmail(val)) {
      return "103".tr;
    }
  }
  if (type == "phone") {
    if (!GetUtils.isPhoneNumber(val)) {
      return "104".tr;
    }
    if (val.length > 15) {
      return "135".tr;
    }
  }
  if (type == "username") {
    if (val.length > 15) {
      return "135".tr;
    }
  }
  if (type == "price") {
    if (val.isEmpty) {
      return "105".tr;
    }
    if (val.length > 7) {
      return "134".tr;
    }
  }
  if (type == "adress") {
    if (val.isEmpty) {
      return "105".tr;
    }
    if (val.length > 25) {
      return "136".tr;
    }
  }

  if (val.isEmpty) {
    return "105".tr;
  }
  if (val.length < min) {
    return "106".tr;
  }
  if (val.length > max) {
    return "107".tr;
  }
}
