import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:souq_elbalad/class/pagename.dart';
import 'package:souq_elbalad/data/auth.dart';
import 'package:souq_elbalad/funcation/handlingdata.dart';
import 'package:souq_elbalad/funcation/statesrequest.dart';


class Checkemailcontroller extends GetxController {
  GlobalKey<FormState> formstate = GlobalKey<FormState>();
  late TextEditingController email;
  Statesrequest statesrequest = Statesrequest.none;
  Checkemaildata checkemaildata = Checkemaildata(Get.find());
  @override
  void onInit() {
    email = TextEditingController();
    super.onInit();
  }

  checkeamil() async {
 if(formstate.currentState!.validate()){
   statesrequest = Statesrequest.loading;
    update();
    var response = await checkemaildata.check(email.text);
    statesrequest = handlingdata(response);
    if (statesrequest == Statesrequest.success) {
      if (response["status"] == "success") {
        Get.toNamed(Pagename.verifycoderforgetpassword,
            arguments: {"email": email.text});
        Get.snackbar("73".tr, "119".tr);
      } else {
        Get.snackbar("80".tr, "85".tr);
      }
    } else {
      statesrequest = Statesrequest.failur;
    }
 }
    update();
  }
}
