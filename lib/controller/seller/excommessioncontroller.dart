import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:souq_elbalad/class/pagename.dart';
import 'package:souq_elbalad/data/user.dart';
import 'package:souq_elbalad/funcation/handlingdata.dart';

import 'package:souq_elbalad/funcation/statesrequest.dart';
import 'package:souq_elbalad/model/commssionmodel.dart';
import 'package:souq_elbalad/servcis/myservcis.dart';

class Excommessioncontroller extends GetxController {
  Statesrequest statesrequest = Statesrequest.none;
  Myservcis myservcis = Get.find();
  Paydata paydata = Paydata(Get.find());
  CommssionModel? commssion;
  @override
  void onInit() {
    statesrequest = Statesrequest.loading;
    commssion = Get.arguments["commssion"];
    update();

    statesrequest = Statesrequest.none;
    super.onInit();
  }

  String statuspay(int val) {
    if (val == 0) {
      return "187".tr;
    }
    if (val == 1) {
      return "188".tr;
    } else {
      return "184".tr;
    }
  }

  showdilog() {
    Get.defaultDialog(
        title: "189".tr,
        middleText: "0${myservcis.sharedPreferences.getInt("number_pay")}",
        cancel: TextButton(
            onPressed: () {
              Get.back();
            },
            child: Text("95".tr)),
        confirm: TextButton(
          onPressed: () {
            updatepay();
            Get.back();
          },
          child: Text("96".tr),
        ));
  }

  updatepay() async {
    statesrequest = Statesrequest.loading;
    update();
    var response =
        await paydata.update(myservcis.sharedPreferences.getInt("id")!);
    statesrequest = handlingdata(response);
    if (statesrequest == Statesrequest.success) {
      if (response["status"] == "success") {
        Get.offAllNamed(Pagename.showstore);
        Get.snackbar("116".tr, "190".tr);
      }
    } else {
      statesrequest = Statesrequest.failur;
    }
    update();
  }
}
