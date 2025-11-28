import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:souq_elbalad/class/pagename.dart';
import 'package:souq_elbalad/data/buyer.dart';
import 'package:souq_elbalad/data/user.dart';
import 'package:souq_elbalad/funcation/handlingdata.dart';
import 'package:souq_elbalad/funcation/statesrequest.dart';
import 'package:souq_elbalad/model/billmodel.dart';
import 'package:souq_elbalad/servcis/myservcis.dart';
import 'package:souq_elbalad/view/photoview.dart';

class Billbuyercontroller extends GetxController {
  List<BillModel> archievebuyer = [];
  ArchieveBuyerData archieveBuyerData = ArchieveBuyerData(Get.find());
  List<BillModel> data = [];
  Statesrequest statesrequest = Statesrequest.none;
  Myservcis myservcis = Get.find();
  BillBuyerData billBuyerData = BillBuyerData(Get.find());
  DeleteOrderData deleteOrderData = DeleteOrderData(Get.find());
  Cancelorderdata cancelorderdata = Cancelorderdata(Get.find());

  getbill() async {
    data.clear();
    statesrequest = Statesrequest.loading;
    update();
    var response = await billBuyerData
        .get(myservcis.sharedPreferences.getInt("id").toString());
    statesrequest = handlingdata(response);
    if (statesrequest == Statesrequest.success) {
      if (response["status"] == "success") {
        List responselist = response["data"];
        data.addAll(responselist.map((e) => BillModel.fromJson(e)));
        print(22222222);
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

  deleteorder(int id) async {
    await deleteOrderData.delete(id.toString());
    data.removeWhere((e) => e.id == id);
    update();
  }

  showdilog(
    String id,
  ) {
    Get.defaultDialog(
        title: "93".tr,
        middleText: "94".tr,
        cancel: TextButton(
            onPressed: () {
              Get.back();
            },
            child: Text("95".tr)),
        confirm: TextButton(
          onPressed: () {
            deleteorder(int.parse(id));
            Get.back();
          },
          child: Text("96".tr),
        ));
  }

  photoview(String link) {
    Get.to(() => Photoview(linkip: link));
  }

  getarchieve() async {
    archievebuyer.clear();
    statesrequest = Statesrequest.loading;
    update();
    var response = await archieveBuyerData
        .get(myservcis.sharedPreferences.getInt("id").toString());
    statesrequest = handlingdata(response);
    if (statesrequest == Statesrequest.success) {
      if (response["status"] == "success") {
        List responselist = response["data"];
        archievebuyer.addAll(responselist.map((e) => BillModel.fromJson(e)));
        Get.toNamed(Pagename.archievebuyer);
      } else {
        Get.toNamed(Pagename.archievebuyer);
      }
    } else {
      statesrequest = Statesrequest.failur;
    }
    update();
  }

  cancelorder(int id) async {
    await cancelorderdata.update(id);
    getbill();
    
    update();
  }
}
