import 'package:get/get.dart';
import 'package:souq_elbalad/class/pagename.dart';

import 'package:souq_elbalad/data/user.dart';
import 'package:souq_elbalad/funcation/curd.dart';
import 'package:souq_elbalad/funcation/handlingdata.dart';
import 'package:souq_elbalad/funcation/statesrequest.dart';
import 'package:souq_elbalad/model/billmodel.dart';
import 'package:souq_elbalad/servcis/myservcis.dart';
import 'package:souq_elbalad/view/photoview.dart';




class Billsellercontroller extends GetxController {
  List<BillModel> archieve = [];
  ArchieveData archieveData = ArchieveData(Get.find());
  UpdateStatusarchieveData updateStatusarchieveData =
      UpdateStatusarchieveData(Get.find());

  List<BillModel> data = [];
  Statesrequest statesrequest = Statesrequest.none;
  Myservcis myservcis = Get.put(Myservcis());
  BillSellerData billSellerData = BillSellerData(Get.put(Curd()));
  UpdateStatusData updateStatusData = UpdateStatusData(Get.put(Curd()));
  getbill() async {
    data.clear();
    statesrequest = Statesrequest.loading;
    update();
    var response = await billSellerData
        .get(myservcis.sharedPreferences.getInt("id").toString());
    statesrequest = handlingdata(response);
    if (statesrequest == Statesrequest.success) {
      if (response["status"] == "success") {
        List responselist = response["data"];
        data.addAll(responselist.map((e) => BillModel.fromJson(e)));
      }
    } else {
      statesrequest = Statesrequest.failur;
    }
    update();
  }

  @override
  void onInit() {
    getbill();

    super.onInit();
  }

  updatestatud(int id) async {
    data.clear();
    statesrequest = Statesrequest.loading;
    update();
    var response = await updateStatusData.update(id.toString());
    statesrequest = handlingdata(response);
    if (statesrequest == Statesrequest.success) {
      if (response["status"] == "success") {
        getbill();
      }
    } else {
      statesrequest = Statesrequest.failur;
    }
    update();
  }

  String status(int val) {
    if (val == 1) {
      return "91".tr;
    }
    if (val == 2) {
      return "109".tr;
    } else {
      return "92".tr;
    }
  }



  photoview(String link) {
    Get.to(() => Photoview(linkip: link));
  }

  updatestatusarchieve(int id) async {
    data.clear();
    statesrequest = Statesrequest.loading;
    update();
    var response = await updateStatusarchieveData.update(id.toString());
    statesrequest = handlingdata(response);
    if (statesrequest == Statesrequest.success) {
      if (response["status"] == "success") {
        getbill();
      }
    } else {
      statesrequest = Statesrequest.failur;
    }
    update();
  }

  getarchieve() async {
    archieve.clear();
    statesrequest = Statesrequest.loading;
    update();
    var response = await archieveData
        .get(myservcis.sharedPreferences.getInt("id").toString());
    statesrequest = handlingdata(response);
    if (statesrequest == Statesrequest.success) {
      if (response["status"] == "success") {
        List responselist = response["data"];
        archieve.addAll(responselist.map((e) => BillModel.fromJson(e)));
        Get.toNamed(Pagename.archieveseller);
      } else {
        Get.toNamed(Pagename.archieveseller);
      }
    } else {
      statesrequest = Statesrequest.failur;
    }
    update();
  }
}
