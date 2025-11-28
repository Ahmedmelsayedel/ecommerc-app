import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:souq_elbalad/class/pagename.dart';
import 'package:souq_elbalad/data/auth.dart';
import 'package:souq_elbalad/funcation/handlingdata.dart';
import 'package:souq_elbalad/funcation/statesrequest.dart';


class Verifyauthcontroller extends GetxController {
  String go = "";
  Returnsendcodedata returnsendcodedata = Returnsendcodedata(Get.find());
  late TextEditingController code;
  GlobalKey<FormState> formstate = GlobalKey<FormState>();
  String? email;
  Verifyauthdata verifyauthdata = Verifyauthdata(Get.find());
  Statesrequest statesrequest = Statesrequest.none;
  @override
  void onInit() {
    email = Get.arguments["email"];
    code = TextEditingController();
    go = Get.arguments["go"] == null ? "" : Get.arguments["go"];
    if (go == "go") {
      resendcode();
    }

    super.onInit();
  }

  entercode() async {
    if (formstate.currentState!.validate()) {
      statesrequest = Statesrequest.loading;
      update();
      var response = await verifyauthdata.code(email!, code.text);
      statesrequest = handlingdata(response);
      if (Statesrequest.success == statesrequest) {
        if (response["status"] == "success") {
          Get.offAllNamed(Pagename.login);
          Get.defaultDialog(title:"123".tr,middleText:"124".tr  );
        } else {
          Get.snackbar("80".tr, "84".tr);
        }
      } else {
        statesrequest = Statesrequest.failur;
      }
    }
    update();
  }

  resendcode() async {
    var response = await returnsendcodedata.send(email!);
    if (response["status"] == "success") {
      Get.snackbar("73".tr, "119".tr);
    }
    update();
  }
}
