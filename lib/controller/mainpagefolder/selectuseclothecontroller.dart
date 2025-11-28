import 'package:get/get.dart';
import 'package:souq_elbalad/class/pagename.dart';
import 'package:souq_elbalad/data/usedclothed.dart';
import 'package:souq_elbalad/funcation/handlingdata.dart';
import 'package:souq_elbalad/funcation/statesrequest.dart';
import 'package:souq_elbalad/model/usedclothemodel.dart';
import 'package:souq_elbalad/servcis/myservcis.dart';
import 'package:souq_elbalad/view/photoview.dart';

class Selectuseclothecontroller extends GetxController {
  Statesrequest statesrequest = Statesrequest.none;
  List<UsedclotheModel> data = [];
  Selectusedclothed selectusedclothed = Selectusedclothed(Get.find());
  Myservcis myservcis = Get.find();
  @override
  void onInit() {
    getusedclothes();
    super.onInit();
  }

  getusedclothes() async {
    data.clear();
    statesrequest = Statesrequest.loading;
    update();

    var response = await selectusedclothed.get();
    statesrequest = Statesrequest.none;
    statesrequest = handlingdata(response);
    if (statesrequest == Statesrequest.success) {
      if (response["status"] == "success") {
        List responsebody = response["data"];
        print(responsebody);
        data.addAll(responsebody.map((e) => UsedclotheModel.formJson(e)));
      }
    } else {
      statesrequest = Statesrequest.failur;
    }
    update();
  }

  photoview(String link) {
    Get.to(() => Photoview(linkip: link));
  }

  gotoaddusedclothe() {
    if (myservcis.sharedPreferences.getInt("id") == null) {
      Get.toNamed(Pagename.login);
    } else {
      Get.toNamed(Pagename.addusedclothes);
    }
  }

  gotopersonusedclothe() {
     if (myservcis.sharedPreferences.getInt("id") == null) {
      Get.toNamed(Pagename.login);
    } else {
    Get.toNamed(Pagename.personusedcloth);
    }
  }
}
