import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:souq_elbalad/class/pagename.dart';

import 'package:souq_elbalad/data/prodcutions.dart';
import 'package:souq_elbalad/data/user.dart';
import 'package:souq_elbalad/funcation/curd.dart';
import 'package:souq_elbalad/funcation/handlingdata.dart';
import 'package:souq_elbalad/funcation/statesrequest.dart';
import 'package:souq_elbalad/model/producationsmodel.dart';
import 'package:souq_elbalad/servcis/myservcis.dart';


class Userdetailscontroller extends GetxController {
  bool none = false;
  int? count;
  int? price;
  int? priceafterdicount;

  Updatecountdata updatecountdata = Updatecountdata(Get.find());

  String? datatoken;

  Addorderdata addorderdata = Addorderdata(Get.put(Curd()));
  Statesrequest statesrequest = Statesrequest.none;
  Myservcis myservcis = Get.put(Myservcis());
  ViewprodcationModel? viewprodcationModel;
  GlobalKey<FormState> formstate = GlobalKey<FormState>();
  late TextEditingController name;
  late TextEditingController phone;
  late TextEditingController adress;
  @override
  void onInit() {
    statesrequest = Statesrequest.loading;
    update();
    viewprodcationModel = Get.arguments["data"];
    price = Get.arguments["price"];
    priceafterdicount =
        (price! - price! * viewprodcationModel!.discount! / 100).toInt();
    print(priceafterdicount);
    count = Get.arguments["count"];



    name = TextEditingController();
    phone = TextEditingController();
    adress = TextEditingController();
    name.text = myservcis.sharedPreferences.getString("buyername") != null
        ? myservcis.sharedPreferences.getString("buyername")!
        : myservcis.sharedPreferences.getString("name")!;
    phone.text = myservcis.sharedPreferences.getString("buyerphone") != null
        ? myservcis.sharedPreferences.getString("buyerphone")!
        : myservcis.sharedPreferences.getInt("phone")!.toString();
    adress.text = myservcis.sharedPreferences.getString("buyeradress") != null
        ? myservcis.sharedPreferences.getString("buyeradress")!
        : "";
    statesrequest = Statesrequest.none;

    super.onInit();
  }

  addOrder() async {
    if (formstate.currentState!.validate()) {
      statesrequest = Statesrequest.loading;
      update();
      var response = await addorderdata.add(
        viewprodcationModel!.nameEn!,
        priceafterdicount.toString(),
        viewprodcationModel!.imageName!,
        name.text,
        phone.text,
        adress.text,
        viewprodcationModel!.priceafterdiscount.toString(),
        viewprodcationModel!.sizeType.toString(),
        viewprodcationModel!.storeId.toString(),
        count!,
        myservcis.sharedPreferences.getInt("id").toString(),
      );
      statesrequest = handlingdata(response);
      if (statesrequest == Statesrequest.success) {
        if (response["status"] == "success") {
          Get.offAllNamed(Pagename.firstpage);
            myservcis.sharedPreferences.setString("1", "home");

         

          myservcis.sharedPreferences.setString("buyername", name.text);
          myservcis.sharedPreferences.setString("buyerphone", phone.text);
          myservcis.sharedPreferences.setString("buyeradress", adress.text);
        
          updatecount();
              Get.snackbar(
            "152".tr,
            "153".tr,
          );

        
        }
      } else {
        statesrequest = Statesrequest.failur;
      }
    }
    update();
  }





  showdilogstore() {
    Get.defaultDialog(
        title: "152".tr,
        middleText: "153".tr,
        cancel: TextButton(
            onPressed: () {
              Get.back();
            },
            child: Text("15".tr)),
        confirm: TextButton(
          onPressed: () {
            Get.back();
          },
          child: Text("14".tr),
        ));
  }

  updatecount() async {
    await updatecountdata.update(
        viewprodcationModel!.id.toString(), count.toString());
    update();
  }
}
