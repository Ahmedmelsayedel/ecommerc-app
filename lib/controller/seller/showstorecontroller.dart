import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:souq_elbalad/class/pagename.dart';
import 'package:souq_elbalad/data/chatdata.dart';
import 'package:souq_elbalad/data/insertstoredata.dart';

import 'package:souq_elbalad/data/prodcutions.dart';
import 'package:souq_elbalad/data/showstore.dart';
import 'package:souq_elbalad/data/user.dart';
import 'package:souq_elbalad/funcation/handlingdata.dart';
import 'package:souq_elbalad/funcation/statesrequest.dart';
import 'package:souq_elbalad/model/commssionmodel.dart';
import 'package:souq_elbalad/model/producationsmodel.dart';
import 'package:souq_elbalad/model/storemodel.dart';
import 'package:souq_elbalad/servcis/myservcis.dart';
import 'package:souq_elbalad/view/photoview.dart';

class Showstorecontroller extends GetxController {
  Deletestoredata deletestoredata = Deletestoredata(Get.find());
  // GoogleSignIn googleSignIn = GoogleSignIn();
  String? token;
  CommssionModel? commssion;
  Userproducationsdata userproducationsdata = Userproducationsdata(Get.find());

  Viewproductionsdata viewproductionsdata = Viewproductionsdata(Get.find());
  List<ViewprodcationModel> dataproducations = [];
  Showstoredata showstoredata = Showstoredata(Get.find());
  SendChatdata sendChatdata = SendChatdata(Get.find());
  Getcommssiondata getcommssiondata = Getcommssiondata(Get.find());

  Statesrequest statesrequest = Statesrequest.none;
  Myservcis myservcis = Get.find();
  List<StoreModel> data = [];
  getstore() async {
    data.clear();
    statesrequest = Statesrequest.loading;
    update();
    var response = await showstoredata
        .get(myservcis.sharedPreferences.getInt("id").toString());
    statesrequest = handlingdata(response);
    if (statesrequest == Statesrequest.success) {
      if (response["status"] == "success") {
        List rsponselist = response["data"];
        data.addAll(rsponselist.map((e) => StoreModel.fromJson(e)));
      }
    } else {
      statesrequest = Statesrequest.failur;
    }
    update();
  }

  @override
  void onInit() async {
    getstore();
    //  await FirebaseMessaging.instance.getToken().then((value) {
    //   token = value;
    //  });
    // sendtoken(token!);

    super.onInit();
  }

  viewproducations(int id,
      [int? sort, int? country, int? province, int? city]) async {
    dataproducations.clear();
    statesrequest = Statesrequest.loading;
    update();
    var response = await viewproductionsdata.get(id.toString());
    statesrequest = handlingdata(response);
    if (statesrequest == Statesrequest.success) {
      if (response["status"] == "success") {
        List responsebody = response["data"];
        dataproducations
            .addAll(responsebody.map((e) => ViewprodcationModel.fromJson(e)));
        Get.toNamed(Pagename.viewproducation, arguments: {
          "id": id,
          "sort": sort,
          "country": country,
          "province": province,
          "city": city
        });
      } else {
        Get.toNamed(Pagename.viewproducation, arguments: {
          "id": id,
          "sort": sort,
          "country": country,
          "province": province,
          "city": city
        });
      }
    } else {
      statesrequest = Statesrequest.failur;
    }
    update();
  }

  goToUpdateStore(StoreModel storeModel) {
    Get.toNamed(Pagename.updatestore, arguments: {"store": storeModel});
  }

  showdilogstore(int id, [String? oldimage]) {
    Get.defaultDialog(
        title: "93".tr,
        middleText: "94".tr,
        cancel: TextButton(
            onPressed: () {
              Get.back();
            },
            child: Text("15".tr)),
        confirm: TextButton(
          onPressed: () {
            deletestore(id, oldimage!);
            Get.back();
          },
          child: Text("14".tr),
        ));
  }

  photoview(String link) {
    Get.to(() => Photoview(linkip: link));
  }

  String deliverytype(int val) {
    if (val == 1) {
      return "100".tr;
    } else {
      return "";
    }
  }

  goToCreatStore() {
    Get.toNamed(Pagename.creatstroe);
  }

  goToSetting(StoreModel store) {
    Get.toNamed(Pagename.setting, arguments: {"store": store});
  }

  logout() {
    myservcis.sharedPreferences.clear();
    // googleSignIn.disconnect();
    Get.offAllNamed(Pagename.login);
  }

  goToBillseller() {
    Get.toNamed(Pagename.billseller);
  }

  goToChangeLanguage() {
    Get.toNamed(Pagename.language);
  }

  goToProfile() {
    Get.toNamed(Pagename.profile);
  }

  goToshowproduction(String name,int id, int sort, int country, int province, int city) {
    myservcis.sharedPreferences.setInt("store1", id);
    myservcis.sharedPreferences.setInt("sort1", sort);
    myservcis.sharedPreferences.setInt("country1", country);
    myservcis.sharedPreferences.setInt("province1", province);
    myservcis.sharedPreferences.setInt("city1", city);
    Get.toNamed(Pagename.viewproducation);

  }

  deletestore(int id, [String? oldimage]) async {
    
    await deletestoredata.delete(id.toString(), oldimage!);
    data.removeWhere((e) => e.id == id);
    update();
  }

  contactus() {
    Get.defaultDialog(title: "156".tr, middleText: "01141693891");
  }

  gotosendmessage() {
    Get.toNamed(Pagename.chatpage);
  }

  gotoChangeNumberPay() {
    Get.toNamed(Pagename.changeNumberPay);
  }

  gotoexcommession() {
    Get.toNamed(Pagename.excommession);
  }

  getcommssion() async {
    statesrequest = Statesrequest.loading;
    update();
    var response =
        await getcommssiondata.get(myservcis.sharedPreferences.getInt("id")!);
    statesrequest = handlingdata(response);
    if (statesrequest == Statesrequest.success) {
      if (response["status"] == "success") {
        commssion = CommssionModel.fromJson(response["data"]);
        Get.toNamed(Pagename.excommession, arguments: {"commssion": commssion});
      }
    } else {
      statesrequest = Statesrequest.failur;
    }
    update();
  }

  void showdilog(String string, String s) {}
}
