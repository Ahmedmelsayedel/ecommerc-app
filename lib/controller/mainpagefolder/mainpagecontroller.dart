import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:souq_elbalad/class/pagename.dart';
import 'package:souq_elbalad/data/prodcutions.dart';
import 'package:souq_elbalad/data/search.dart';
import 'package:souq_elbalad/data/user.dart';
import 'package:souq_elbalad/funcation/handlingdata.dart';
import 'package:souq_elbalad/funcation/statesrequest.dart';
import 'package:souq_elbalad/model/producationsmodel.dart';

import 'package:souq_elbalad/model/storemodel.dart';
import 'package:souq_elbalad/servcis/myservcis.dart';

class Mainpagecontroller extends GetxController {
  Statesrequest statesrequest = Statesrequest.none;
  List<StoreModel> searchdatalist = [];
  Searchdata searchdata = Searchdata(Get.find());
  TopPaydata topPaydata = TopPaydata(Get.find());
  bool issearch = false;
  late TextEditingController search;
  ScrollController scrollController1 = ScrollController();
  Storehightratedata storehightratedata = Storehightratedata(Get.find());
  List<StoreModel> data = [];
  List<ViewprodcationModel> toppaylist = [];
  Myservcis myservcis = Get.find();

  late Timer timer;

  searchactive() {
    issearch = true;
    searchitem();
    update();
  }

  searchoff(val) {
    if (val == "") {
      issearch = false;
    }
    update();
  }

  searchitem() async {
    searchdatalist.clear();
    statesrequest = Statesrequest.loading;
    var response = await searchdata.select(search.text);
    statesrequest = handlingdata(response);
    if (statesrequest == Statesrequest.success) {
      if (response["status"] == "success") {
        List listresponse = response["data"];
        searchdatalist.addAll(listresponse.map((e) => StoreModel.fromJson(e)));
      }
    } else {
      statesrequest = Statesrequest.failur;
    }
    update();
  }

  String deliverytype(int val) {
    if (val == 1) {
      return "100".tr;
    } else {
      return "";
    }
  }

  @override
  void onInit() {
    search = TextEditingController();
    selectstorerate();
    toppayproduction();
    startAutoScroll();
    super.onInit();
  }

  startAutoScroll() {
    timer = Timer.periodic(Duration(milliseconds: 2000), (timer) {
      if (scrollController1.hasClients) {
        if (scrollController1.position.pixels >=
            scrollController1.position.maxScrollExtent - 5) {
          // عند الوصول للنهاية، ارجع إلى البداية
          scrollController1.jumpTo(0.0);
        } else {
          // استمر في التمرير
          scrollController1.animateTo(
            scrollController1.offset+ 9.0,
            duration: Duration(milliseconds: 500),
            curve: Curves.ease,
          );
        }
      }
    });
  }

  @override
  void dispose() {
    startAutoScroll();
    super.dispose();
  }

  gotoviewstore(int id) {
    Get.toNamed(Pagename.viewstore, arguments: {"id": id});
  }

  selectstorerate() async {
    data.clear();
    statesrequest = Statesrequest.loading;
    var response = await storehightratedata.get();
    statesrequest = handlingdata(response);
    if (statesrequest == Statesrequest.success) {
      if (response["status"] == "success") {
        List listresponse = response["data"];
        data.addAll(listresponse.map((e) => StoreModel.fromJson(e)));
      }
    } else {
      statesrequest = Statesrequest.failur;
    }
    update();
  }

  toppayproduction() async {
    toppaylist.clear();
    statesrequest = Statesrequest.loading;
    var response =
        await topPaydata.add(0);
    statesrequest = handlingdata(response);
    if (statesrequest == Statesrequest.success) {
      if (response["status"] == "success") {
        List listresponse = response["data"];
        toppaylist
            .addAll(listresponse.map((e) => ViewprodcationModel.fromJson(e)));
      }
    } else {
      statesrequest = Statesrequest.failur;
    }
    update();
  }

  gotoviewproduction(StoreModel data2) {
    Get.toNamed("/production/${data2.nameEn}", arguments: {"data2": data2});
  }

  gotosendmessage() {
    Get.toNamed(Pagename.chatpage);
  }

  contactus() {
    Get.defaultDialog(title: "156".tr, middleText: "01141693891");
  }

  goToStoreFollow() {
    Get.toNamed(Pagename.storefollow);
  }

  goToBasket() {
    Get.toNamed(Pagename.billbuyer);
  }

  goTohome() {
    Get.toNamed(Pagename.home);
  }

  goToProfile() {
    Get.toNamed(Pagename.profile);
  }

  gotofav() {
    Get.offAndToNamed(Pagename.favourite);
  }

  gotobasket() {
    Get.offAndToNamed(Pagename.billbuyer);
  }

  gotooffer() {
    Get.offAndToNamed(Pagename.offer);
  }

  goToproductionview(StoreModel data2) {
    // myservcis.sharedPreferences.setInt("storeid", data2.id!);
    // myservcis.sharedPreferences.setString("sellername", data2.personName!);
    // myservcis.sharedPreferences.setInt("sellernumber", data2.phoneNumber!);
    // myservcis.sharedPreferences.setString("sellerstreet", data2.street!);

    Get.toNamed(Pagename.productionview, arguments: {"data2": data2});
  }

  login() {
    Get.toNamed(Pagename.login);
  }

  logout() {
    myservcis.sharedPreferences.clear();
    //    googleSignIn.disconnect();
    Get.offAllNamed(Pagename.login);
    myservcis.sharedPreferences.setString("bording", "done");
  }

  goToProductionsdetails(ViewprodcationModel view) {
    Get.toNamed(Pagename.productiondetails, arguments: {"data": view});
  }
}
