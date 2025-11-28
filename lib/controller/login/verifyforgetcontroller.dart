import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:souq_elbalad/class/pagename.dart';
import 'package:souq_elbalad/data/auth.dart';
import 'package:souq_elbalad/funcation/handlingdata.dart';
import 'package:souq_elbalad/funcation/statesrequest.dart';


class Verifyforgetcontroller extends GetxController {
  GlobalKey<FormState> formstate = GlobalKey<FormState>();
  late TextEditingController code;
  String? email;
  Verifyforgetdata verifyauthdata = Verifyforgetdata(Get.find());
  Statesrequest statesrequest = Statesrequest.none;
  @override
  void onInit() {
    email = Get.arguments["email"];
    code = TextEditingController();
    super.onInit();
  }

  entercode() async {
   if(formstate.currentState!.validate()){
    statesrequest = Statesrequest.loading;
    update();
    var response = await verifyauthdata.code(email!, code.text);
    statesrequest = handlingdata(response);
    if (Statesrequest.success == statesrequest) {
      if (response["status"] == "success") {
        Get.toNamed(Pagename.restpassword, arguments: {"email": email});
      } else {
        Get.snackbar("80".tr, "84".tr);
      }
    } else {
      statesrequest = Statesrequest.failur;
    }
   }
    update();
  }
}
