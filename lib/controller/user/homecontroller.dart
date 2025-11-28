import 'package:drop_down_list/model/selected_list_item.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:souq_elbalad/class/appcolor.dart';
import 'package:souq_elbalad/class/pagename.dart';
import 'package:souq_elbalad/data/country.dart';
import 'package:souq_elbalad/data/prodcuttypedata.dart';
import 'package:souq_elbalad/data/user.dart';

import 'package:souq_elbalad/funcation/handlingdata.dart';
import 'package:souq_elbalad/funcation/statesrequest.dart';
import 'package:souq_elbalad/model/citymodel.dart';
import 'package:souq_elbalad/model/countrymodel.dart';
import 'package:souq_elbalad/model/productmodel.dart';
import 'package:souq_elbalad/model/provincemodel.dart';
import 'package:souq_elbalad/model/storemodel.dart';
import 'package:souq_elbalad/servcis/myservcis.dart';

class Homecontroller extends GetxController {
  String? token;

  Myservcis myservcis = Get.put(Myservcis());

  GlobalKey<FormState> formstate = GlobalKey<FormState>();
  List<StoreModel> data = [];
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
  Viewstoredata viewstoredata = Viewstoredata(Get.find());

  late TextEditingController countryname;
  late TextEditingController countryid;
  late TextEditingController provencename;
  late TextEditingController provinceid;
  late TextEditingController cityname;
  late TextEditingController cityid;
  late TextEditingController productname;
  late TextEditingController productid;

  @override
  void onInit() async {
    statesrequest = Statesrequest.loading;

    countryname = TextEditingController();
    countryid = TextEditingController();
    provencename = TextEditingController();
    provinceid = TextEditingController();
    cityname = TextEditingController();
    cityid = TextEditingController();
    productname = TextEditingController();
    productid = TextEditingController();

    //   await FirebaseMessaging.instance.getToken().then((value) {
    //  token = value;
    //});

    // getcountry();
    getprovince(3.toString());
    getproduct();

    statesrequest = Statesrequest.none;

    super.onInit();
  }

  goToViewStore() {
    Get.toNamed(Pagename.viewstore, arguments: {"storeModel": data});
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
              name:province[i].nameAr!,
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

  selectstoreuser() async {
    if (formstate.currentState!.validate()) {
      data.clear();
      statesrequest = Statesrequest.loading;
      update();
      var response = await viewstoredata.get(
          countryid.text, provinceid.text, cityid.text, productid.text);
      statesrequest = handlingdata(response);
      if (statesrequest == Statesrequest.success) {
        if (response["status"] == "success") {
          List responselist = response["data"];
          data.addAll(responselist.map((e) => StoreModel.fromJson(e)));
          myservcis.sharedPreferences.setString("3", "userpage");

          Get.toNamed(Pagename.viewstore, arguments: {
            "storeModel": data,
          });
        } else {
          Get.snackbar("97".tr, "98".tr, backgroundColor: Appcolor.thirdcolor);
        }
      } else {
        statesrequest = Statesrequest.failur;
      }
      update();
    }
  }

  goToBillSeller() {
    Get.toNamed(Pagename.billseller);
  }

  goToBillBuyer() {
    Get.toNamed(Pagename.billbuyer);
  }

  logout() {
    myservcis.sharedPreferences.clear();

    Get.offAllNamed(Pagename.login);
  }

  goToChangeLanguage() {
    Get.toNamed(Pagename.language);
  }

  goToStore() {
    Get.toNamed(Pagename.showstore);
  }

  goToProfile() {
    Get.toNamed(Pagename.profile);
  }

  goToviewstoreuser() {
    if (formstate.currentState!.validate()) {
      Get.offNamed(Pagename.viewstore);

     
      storge("country", 3.toString());
      storge("province", provinceid.text);
      storge("city", cityid.text);
      storge("product", productid.text);
       if( myservcis.sharedPreferences.getInt("id") != null){
      myservcis.sharedPreferences.setString("3", "userpage");
       myservcis.sharedPreferences.setString("1", "");
      }
    }
  }

  storge(String key, String value) {
    myservcis.sharedPreferences.setString(key, value);
    update();
  }
}
