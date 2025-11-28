import 'package:drop_down_list/model/selected_list_item.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:souq_elbalad/class/pagename.dart';
import 'package:souq_elbalad/data/country.dart';
import 'package:souq_elbalad/data/insertstoredata.dart';
import 'package:souq_elbalad/data/prodcuttypedata.dart';

import 'package:souq_elbalad/funcation/handlingdata.dart';
import 'package:souq_elbalad/funcation/statesrequest.dart';
import 'package:souq_elbalad/model/citymodel.dart';
import 'package:souq_elbalad/model/countrymodel.dart';
import 'package:souq_elbalad/model/productmodel.dart';
import 'package:souq_elbalad/model/provincemodel.dart';
import 'package:souq_elbalad/servcis/myservcis.dart';

class Creatstorecontroller extends GetxController {
//  int? commession;
  Myservcis myservcis = Get.find();
  String type = "";
  GlobalKey<FormState> formstate = GlobalKey<FormState>();
  // Commessiondata commessiondata = Commessiondata(Get.find());
  List<CountryModel> country = [];
  List<SelectedListItem> countrylist = [];
  List<SelectedListItem> provincelist = [];
  List<ProvinceModel> province = [];
  List<SelectedListItem> citylist = [];
  List<CityModel> city = [];
  List<SelectedListItem> producttypelist = [];
  List<ProductModel> producttype = [];
  Porvincedata porvincedata = Porvincedata(Get.find());
  Statesrequest statesrequest = Statesrequest.none;
  Countrydata countrydata = Countrydata(Get.find());
  Citydata citydata = Citydata(Get.find());
  Prodcuttypedata prodcuttypedata = Prodcuttypedata(Get.find());
  Insertstoredata insertstoredata = Insertstoredata(Get.find());

  late TextEditingController name;
  late TextEditingController id;
  late TextEditingController name2;
  late TextEditingController id2;
  late TextEditingController name3;
  late TextEditingController id3;
  late TextEditingController name4;
  late TextEditingController id4;

  late TextEditingController storename;

  late TextEditingController storenamearabic;
  late TextEditingController street;
  @override
  void onInit() {
    name = TextEditingController();
    id = TextEditingController();
    name2 = TextEditingController();
    id2 = TextEditingController();
    name3 = TextEditingController();
    id3 = TextEditingController();
    name4 = TextEditingController();
    id4 = TextEditingController();
    storename = TextEditingController();
    storenamearabic = TextEditingController();
    street = TextEditingController();
    // getcountry();
    getprovince(3.toString());
    getproduct();
    //  getcommession();
    super.onInit();
  }

  getcountry() async {
    statesrequest = Statesrequest.loading;
    update();
    var response = await countrydata.country();
    statesrequest = handlingdata(response);
    if (statesrequest == Statesrequest.success) {
      if (response["status"] == "success") {
        List responsemap = response["data"];
        country.addAll(responsemap.map((e) => CountryModel.fromJson(e)));
        for (int i = 0; i < country.length; i++) {
          countrylist.add(SelectedListItem(
              name: country[i].nameAr!,
              value: country[i].id.toString()));
        }
      }
    } else {
      statesrequest = Statesrequest.failur;
    }

    update();
  }

  getprovince(String id) async {
    provincelist.clear();
    province.clear();
    statesrequest = Statesrequest.loading;
    update();
    var response = await porvincedata.country(id);
    statesrequest = handlingdata(response);
    if (statesrequest == Statesrequest.success) {
      if (response["status"] == "success") {
        List responselist = response["data"];
        province.addAll(responselist.map((e) => ProvinceModel.fromJson(e)));
        for (int i = 0; i < province.length; i++) {
          provincelist.add(SelectedListItem(
              name: province[i].nameAr!,
              value: province[i].id.toString()));
        }
      }
    } else {
      statesrequest = Statesrequest.failur;
    }

    update();
  }

  getcity(String id) async {
    citylist.clear();
    city.clear();
    statesrequest = Statesrequest.loading;
    update();
    var response = await citydata.country(id);
    statesrequest = handlingdata(response);
    if (statesrequest == Statesrequest.success) {
      if (response["status"] == "success") {
        List responselist = response["data"];
        city.addAll(responselist.map((e) => CityModel.fromJson(e)));
        for (int i = 0; i < city.length; i++) {
          citylist.add(SelectedListItem(
              name: city[i].nameAr!,
              value: city[i].id.toString()));
        }
      }
    } else {
      statesrequest = Statesrequest.failur;
    }

    update();
  }

  changeval(val) {
    if (val == "1") {
      type = "1";
    } else {
      type = "0";
    }
    update();
  }

  getproduct() async {
    statesrequest = Statesrequest.loading;
    update();
    var response = await prodcuttypedata.type();
    statesrequest = handlingdata(response);
    if (statesrequest == Statesrequest.success) {
      if (response["status"] == "success") {
        List responsemap = response["data"];
        producttype.addAll(responsemap.map((e) => ProductModel.fromJson(e)));
        for (int i = 0; i < producttype.length; i++) {
          producttypelist.add(SelectedListItem(
              name: producttype[i].nameAr!,
              value: producttype[i].id.toString()));
        }
      }
    } else {
      statesrequest = Statesrequest.failur;
    }

    update();
  }

  insertstore() async {
    if (formstate.currentState!.validate()) {
      statesrequest = Statesrequest.loading;
      var response = await insertstoredata.insert(
          storename.text,
          storenamearabic.text,
          myservcis.sharedPreferences.getInt("phone").toString(),
          3.toString(),
          myservcis.sharedPreferences.getString("name")!,
          id2.text,
          id3.text,
          id4.text,
          type,
          name.text,
          name2.text,
          name3.text,
          name4.text,
          myservcis.sharedPreferences.getInt("id").toString(),
          street.text);
      statesrequest = handlingdata(response);
      if (statesrequest == Statesrequest.success) {
        if (response["status"] == "success") {
          Get.offAllNamed(Pagename.showstore);
        }
      } else {
        statesrequest = Statesrequest.failur;
      }
    }
    update();
  }

  showdilogstore() {
    Get.defaultDialog(
        title: "121".tr,
        middleText: "122".tr,
        cancel: TextButton(
            onPressed: () {
              Get.back();
            },
            child: Text("15".tr)),
        confirm: TextButton(
          onPressed: () {
            insertstore();
            Get.back();
          },
          child: Text("14".tr),
        ));
  }

  // getcommession() async {
  //  var response = await commessiondata.get();
  // if (response["status"] == "success") {
  //   commession = response["data"]["number"];
  //   print(commession);
  // }
  //}
}
