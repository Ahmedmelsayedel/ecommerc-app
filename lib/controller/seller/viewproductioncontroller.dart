import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';

import 'package:souq_elbalad/class/pagename.dart';
import 'package:souq_elbalad/data/prodcutions.dart';
import 'package:souq_elbalad/funcation/handlingdata.dart';

import 'package:souq_elbalad/funcation/statesrequest.dart';
import 'package:souq_elbalad/model/producationsmodel.dart';

import 'package:souq_elbalad/servcis/myservcis.dart';

class Viewproductioncontroller extends GetxController {
  int? sort;
  int? country;
  int? province;
  int? city;
  String? fulllink;
  String? currenpage;
  Statesrequest statesrequest = Statesrequest.none;
  Deleteproducationsdata deleteproducationsdata =
      Deleteproducationsdata(Get.find());
  Userproducationsdata userproducationsdata = Userproducationsdata(Get.find());

  //List<ViewprodcationModel> listfav = [];

  Myservcis myservcis = Get.find();
  List datadetails = [];

  int? id;
  @override
  void onInit() {
    statesrequest = Statesrequest.loading;
    update();
    // sort = Get.arguments["sort"];
    // country = Get.arguments["country"];
    //  province = Get.arguments["province"];
    // city = Get.arguments["city"];

    sort = myservcis.sharedPreferences.getInt("sort1");
    country = myservcis.sharedPreferences.getInt("country1");
    province = myservcis.sharedPreferences.getInt("province1");
    city = myservcis.sharedPreferences.getInt("city1");
    id = myservcis.sharedPreferences.getInt("store1");


    // if (Get.arguments["id"] == null) {
    //   id = Get.arguments["storeid"];
    // } else {
    //   id = Get.arguments["id"];
    // }
    viewproducations();
    statesrequest = Statesrequest.none;
    super.onInit();
  }

  goToAddProductions() {
    Get.toNamed(Pagename.addproducation, arguments: {
      "id": id,
      "sort": sort,
      "country": country,
      "province": province,
      "city": city
    });
  }

  viewproducations() async {
    // dataproducations.clear();
    datadetails.clear();
    statesrequest = Statesrequest.loading;
    update();
    var response = await userproducationsdata.get(
        id.toString(), myservcis.sharedPreferences.getInt("id").toString());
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
        //  Get.snackbar("97".tr, "101".tr, backgroundColor: Appcolor.thirdcolor);
      }
    } else {
      statesrequest = Statesrequest.failur;
    }
    update();
  }

  goToProductionsDetails(ViewprodcationModel viewprodcationmodel) {
    Get.toNamed(Pagename.productiondetails,
        arguments: {"producations": viewprodcationmodel});
  }

  deleteproducation(String id, String oldiamge) async {
    await deleteproducationsdata.delete(id, oldiamge);
    datadetails.removeWhere((e) => e.id == int.parse(id));

    update();
  }

  showdilog(String id, String oldiamge) {
    Get.defaultDialog(
        title: "93".tr,
        middleText: "99".tr,
        cancel: TextButton(
            onPressed: () {
              Get.back();
            },
            child: Text("95".tr)),
        confirm: TextButton(
          onPressed: () {
            deleteproducation(id, oldiamge);
            viewproducations();
            Get.back();
          },
          child: Text("96".tr),
        ));
  }

 
}
