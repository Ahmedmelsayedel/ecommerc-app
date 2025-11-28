import 'package:flutter/material.dart';

import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:souq_elbalad/class/pagename.dart';
import 'package:souq_elbalad/data/auth.dart';
import 'package:souq_elbalad/funcation/handlingdata.dart';
import 'package:souq_elbalad/funcation/statesrequest.dart';


class Signincontroller extends GetxController {
  String type = "";
  Statesrequest statesrequest = Statesrequest.none;
  Signindata signindata = Signindata(Get.find());
  GlobalKey<FormState> fomstate = GlobalKey<FormState>();
  late TextEditingController username;
  late TextEditingController email;
  late TextEditingController password;
  late TextEditingController phone;
  @override
  void onInit() {
    username = TextEditingController();
    email = TextEditingController();
    password = TextEditingController();
    phone = TextEditingController();

    super.onInit();
  }

  creataccoutn() async {
    if (fomstate.currentState!.validate()) {
      statesrequest = Statesrequest.loading;
      update();
      var response = await signindata.senddata(
          username.text, email.text, password.text, phone.text,type);
      statesrequest = handlingdata(response);
      if (statesrequest == Statesrequest.success) {
        if (response["status"] == "success") {
          Get.toNamed(Pagename.verifycodesignin,
              arguments: {"email": email.text});
         Get.snackbar("73".tr, "119".tr);
        } else {
          Get.snackbar('80'.tr, "83".tr);
        }
      } else {
        statesrequest = Statesrequest.failur;
      }
    } 
    update();
  }

  bool ishide = true;
  changehidepass() {
    ishide = ishide == false ? true : false;
    update();
  }
 changeval(val) {
    if (val == "1") {
      type = "1";
    } else {
      type = "0";
    }
    update();
  }
}
