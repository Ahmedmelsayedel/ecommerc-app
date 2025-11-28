import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:souq_elbalad/class/pagename.dart';
import 'package:souq_elbalad/data/usedclothed.dart';
import 'package:souq_elbalad/funcation/handlingdata.dart';
import 'package:souq_elbalad/funcation/imagefile.dart';

import 'package:souq_elbalad/funcation/statesrequest.dart';
import 'package:souq_elbalad/servcis/myservcis.dart';

class Addusedclothescontroller extends GetxController {
  Statesrequest statesrequest = Statesrequest.none;
  GlobalKey<FormState> formstate = GlobalKey<FormState>();
  Addusedclothed addusedclothed = Addusedclothed(Get.find());
  late TextEditingController phone;
  Myservcis myservcis = Get.find();
  @override
  void onInit() {
    phone = TextEditingController();
    super.onInit();
  }

  PlatformFile? files;
  choosefile() async {
    files = await fileUploadImage();
    print("////////////////////////////$files");
    update();
  }

  usedclothed() async {
    statesrequest = Statesrequest.loading;
    update();
    var response = await addusedclothed.add(
        phone.text, myservcis.sharedPreferences.getInt("id")!, files!);
    statesrequest = handlingdata(response);
    if (statesrequest == Statesrequest.success) {
      if (response["status"] == "success") {
        Get.offNamed(Pagename.personusedcloth);
      }
    } else {
      statesrequest = Statesrequest.failur;
    }
    update();
  }
}
