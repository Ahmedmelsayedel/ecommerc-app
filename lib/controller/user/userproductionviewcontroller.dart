import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:souq_elbalad/class/appcolor.dart';
import 'package:souq_elbalad/class/pagename.dart';
import 'package:souq_elbalad/data/favourite.dart';
import 'package:souq_elbalad/data/follow.dart';

import 'package:souq_elbalad/data/prodcutions.dart';
import 'package:souq_elbalad/data/user.dart';
import 'package:souq_elbalad/funcation/handlingdata.dart';
import 'package:souq_elbalad/funcation/statesrequest.dart';
import 'package:souq_elbalad/model/producationsmodel.dart';
import 'package:souq_elbalad/model/storemodel.dart';

import 'package:souq_elbalad/servcis/myservcis.dart';
import 'package:souq_elbalad/view/photoview.dart';

class Userproductionviewcontroller extends GetxController {
  String? datatoken;
  int count = 1;
  bool? isfollow;
  int? storeid;
  int? phone;
  String? name;
  String? street;
  int? followercount;
  String? thisrout;
  String? link;

  Viewproductionsdata viewproductionsdata = Viewproductionsdata(Get.find());

  Addfavouritedata addfavouritedata = Addfavouritedata(Get.find());
  Deletefavouritedata deletefavouritedata = Deletefavouritedata(Get.find());
  Myservcis myservcis = Get.find();
  Rateuserdata rateuserdata = Rateuserdata(Get.find());
  List datadetails = [];
  StoreModel? storeModel;
  Selectfollowdata selectfollowdata = Selectfollowdata(Get.find());
  Deletefollowdata deletefollowdata = Deletefollowdata(Get.find());
  Insertfollowdata insertfollowdata = Insertfollowdata(Get.find());

  Updatefollowdata updatefollowdata = Updatefollowdata(Get.find());
  Userproducationsdata userproducationsdata = Userproducationsdata(Get.find());
  List<ViewprodcationModel> dataproducations = [];

  Statesrequest statesrequest = Statesrequest.loading;
  @override
  void onInit() {
    statesrequest = Statesrequest.loading;
    super.onInit();
 //   if (myservcis.sharedPreferences.getInt("id") == null) {
//      Future.microtask(() => Get.toNamed(Pagename.login));
 //     return;
  //  }
    storeid = myservcis.sharedPreferences.getInt("storeid");
    //  phone = myservcis.sharedPreferences.getInt("sellernumber");
    // name = myservcis.sharedPreferences.getString("sellername");
    // street = myservcis.sharedPreferences.getString("sellerstreet");

    storeModel = Get.arguments["data2"];
    followercount = storeModel!.followers;
    thisrout = Get.currentRoute;
    link = "https://expnasion.site/#/$thisrout";

    // storeid = myservcis.sharedPreferences.getInt("storeid");

    // datadetails.clear();
    // storeid = Get.arguments["data"];
    // datadetails = Get.arguments["data"];

    selectfollow();

    viewproducations();
    print("//////////////////////////////////////////////////////end");

    update();

    statesrequest = Statesrequest.none;
  }

  photoview(String link) {
    Get.to(() => Photoview(linkip: link));
  }

  goToProductionsdetails(ViewprodcationModel view) {
    Get.toNamed(Pagename.productiondetails, arguments: {"data": view});
  }

  sendrate(int rate) async {
    await rateuserdata.send(
        rate, myservcis.sharedPreferences.getInt("id")!, storeModel!.id!);
    Get.offAllNamed(Pagename.viewstore);
  }

  selectfollow() async {
    statesrequest = Statesrequest.loading;
    update();
    var response = await selectfollowdata.select(
        myservcis.sharedPreferences.getInt("id").toString(),
        storeModel!.id.toString());

    if (response["status"] == "success") {
      isfollow = true;
      print("===========================$isfollow");
    } else {
      isfollow = false;
      print("===========================$isfollow");
    }

    statesrequest = Statesrequest.none;

    update();
  }

  follow() async {
    //  statesrequest = Statesrequest.loading;
    var response = await insertfollowdata.insert(
        myservcis.sharedPreferences.getInt("id").toString(),
        storeModel!.id.toString());
    //  statesrequest = handlingdata(response);
    // if (statesrequest == Statesrequest.success) {
    if (response["status"] == "success") {
      isfollow = true;
      //  followercount = followercount! + 1;
      updatefollow();
    }
    //  }
    update();
  }

  unfollow() async {
    //  statesrequest = Statesrequest.loading;
    var response = await deletefollowdata.delete(
        myservcis.sharedPreferences.getInt("id").toString(),
        storeModel!.id.toString());
    // statesrequest = handlingdata(response);
    // if (statesrequest == Statesrequest.success) {
    if (response["status"] == "success") {
      isfollow = false;
      followercount = followercount! - 1;

      print("===========================$isfollow");
      updatefollow();
    }
    // }
    update();
  }

  changefollow() {
    print(isfollow);
    isfollow == false ? follow() : unfollow();
    update();
  }

  updatefollow() async {
    var response = await updatefollowdata.update(storeModel!.id.toString());
    if (response["status"] == "success") {
      print("===========================update");
    } else {
      print("===========================unupdate");
    }
    update();
  }

  viewproducations() async {
    // dataproducations.clear();
    datadetails.clear();
    statesrequest = Statesrequest.loading;
    update();
    var response = await userproducationsdata.get(storeModel!.id.toString(),
        myservcis.sharedPreferences.getInt("id").toString());
    statesrequest = handlingdata(response);
    if (statesrequest == Statesrequest.success) {
      if (response["status"] == "success") {
        print("view[start]");
        List responsebody = response["data"];
        datadetails.addAll(responsebody);
        //  datadetails
        // .addAll(responsebody.map((e) => ViewprodcationModel.fromJson(e)));
        print("view[done]");
      } else {
        Get.snackbar("97".tr, "101".tr, backgroundColor: Appcolor.thirdcolor);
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

  checkauthtorate(int rate) {
    myservcis.sharedPreferences.getInt("id") == null
        ? Get.toNamed(Pagename.login)
        : sendrate(rate);
  }

  checkauthtofollow() {
    myservcis.sharedPreferences.getInt("id") == null
        ? Get.toNamed(Pagename.login)
        : changefollow();
  }

  copylink(BuildContext context) {
    Clipboard.setData(ClipboardData(text: link!));
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text("تم النسخ"),
      duration: Duration(seconds: 1),
    ));
  }
}
