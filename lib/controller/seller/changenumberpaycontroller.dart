import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:souq_elbalad/class/pagename.dart';
import 'package:souq_elbalad/data/user.dart';
import 'package:souq_elbalad/funcation/handlingdata.dart';
import 'package:souq_elbalad/funcation/statesrequest.dart';
import 'package:souq_elbalad/servcis/myservcis.dart';
import 'package:souq_elbalad/view/user/producationview.dart';

class Changenumberpaycontroller extends GetxController {
  GlobalKey<FormState> formstate = GlobalKey<FormState>();
  Statesrequest statesrequest = Statesrequest.none;
  Myservcis myservcis = Get.find();
  ChangeNumberPaydata changeNumberPaydata = ChangeNumberPaydata(Get.find());
  late TextEditingController number;
  @override
  void onInit() {
    number = TextEditingController();
    super.onInit();
  }

  changenumberpay()async {
    if (formstate.currentState!.validate()) {
      statesrequest = Statesrequest.loading;
      update();
      var response = await  changeNumberPaydata.change(
          myservcis.sharedPreferences.getInt("id")!, number.text);
      statesrequest = handlingdata(response);
      if (statesrequest == Statesrequest.success) {
       if (response["status"]== "success") {
          Get.offAllNamed(Pagename.showstore);
          myservcis.sharedPreferences.setInt("number_pay", number.text.toInt());
          Get.snackbar("116".tr, "117".tr);
        }
      } else {
        statesrequest = Statesrequest.failur;
      }
    }
    update();
  }
}
