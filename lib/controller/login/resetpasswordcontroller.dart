import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:souq_elbalad/class/pagename.dart';
import 'package:souq_elbalad/data/auth.dart';
import 'package:souq_elbalad/funcation/handlingdata.dart';
import 'package:souq_elbalad/funcation/statesrequest.dart';


class Resetpasswordcontroller extends GetxController {
  String? email;
  GlobalKey<FormState> fomstate = GlobalKey<FormState>();
  late TextEditingController password;
  late TextEditingController password2;
  Statesrequest statesrequest = Statesrequest.none;
  Resetpassworddata resetpassworddata = Resetpassworddata(Get.find());
  resetpass() async {
    if (fomstate.currentState!.validate()) {
      if (password.text == password2.text) {
        statesrequest = Statesrequest.loading;
        update();
        var response = await resetpassworddata.reset(email!, password.text);
        statesrequest = handlingdata(response);
        if (statesrequest == Statesrequest.success) {
          if (response["status"] == "success") {
            Get.offAllNamed(Pagename.login);
          }
        } else {
          statesrequest = Statesrequest.failur;
        }
      } else {
        return Get.snackbar("80".tr, "86".tr);
      }
    } else {
    
    }
    update();
  }

  @override
  void onInit() {
    password = TextEditingController();
    password2 = TextEditingController();
    email = Get.arguments["email"];
 
    super.onInit();
  }
   bool ishide = true;
   bool ishide2 = true;
  changehidepass() {
 ishide=ishide == false ? true : false;
    update();
  }
   changehidepass2() {
 ishide2=ishide2 == false ? true : false;
    update();
  }
}
