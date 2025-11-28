import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:souq_elbalad/class/appcolor.dart';
import 'package:souq_elbalad/class/pagename.dart';
import 'package:souq_elbalad/data/favourite.dart';
import 'package:souq_elbalad/data/prodcutions.dart';
import 'package:souq_elbalad/data/search.dart';
import 'package:souq_elbalad/data/user.dart';
import 'package:souq_elbalad/funcation/handlingdata.dart';
import 'package:souq_elbalad/funcation/statesrequest.dart';
import 'package:souq_elbalad/model/producationsmodel.dart';
import 'package:souq_elbalad/model/storemodel.dart';
import 'package:souq_elbalad/servcis/myservcis.dart';

class Viewstoreusercontroller extends GetxController {
  String? country;
  String? city;
  String? province;
  String? product;
  Viewfavouritedata viewfavouritedata = Viewfavouritedata(Get.find());
  StoreCatagriesdata storeCatagriesdata = StoreCatagriesdata(Get.find());
  // GoogleSignIn googleSignIn = GoogleSignIn();
  TextEditingController? search;
  List<StoreModel> searchdatalist = [];
  Searchdata searchdata = Searchdata(Get.find());
  List<ViewprodcationModel> listfav = [];
  Viewstoredata viewstoredata = Viewstoredata(Get.find());
  Offerdata offerdata = Offerdata(Get.find());

  List<StoreModel> data = [];
  List<ViewprodcationModel> offer = [];
  Userproducationsdata userproducationsdata = Userproducationsdata(Get.find());
  List dataproducations = [];
  Myservcis myservcis = Get.find();
  Statesrequest statesrequest = Statesrequest.loading;
  int? catagiresid;
  @override
  void onInit() {
    product = myservcis.sharedPreferences.getString("product");
    city = myservcis.sharedPreferences.getString("city");
    country = myservcis.sharedPreferences.getString("country");
    province = myservcis.sharedPreferences.getString("province");
    if (Get.arguments != null && Get.arguments["id"] != null) {
      catagiresid = Get.arguments["id"];
    } else {
      catagiresid = 0;
    }

    if (catagiresid == 0) {
      selectstoreuser();
    } else {
      getstorecatagries(catagiresid!);
    }

    super.onInit();

    search = TextEditingController();
  }

  String deliverytype(int val) {
    if (val == 1) {
      return "100".tr;
    } else {
      return "";
    }
  }

  viewproducations(int id, StoreModel data2) async {
    dataproducations.clear();
    statesrequest = Statesrequest.loading;
    update();
    var response = await userproducationsdata.get(
        id.toString(), myservcis.sharedPreferences.getInt("id").toString());
    statesrequest = handlingdata(response);
    if (statesrequest == Statesrequest.success) {
      if (response["status"] == "success") {
        List responsebody = response["data"];
        dataproducations.addAll(responsebody);
        Get.toNamed(Pagename.productionview,
            arguments: {"data": dataproducations, "data2": data2});
      } else {
        Get.snackbar("97".tr, "101".tr, backgroundColor: Appcolor.thirdcolor);
      }
    } else {
      statesrequest = Statesrequest.failur;
    }
    update();
  }

  bool issearch = false;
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
    var response = await searchdata.select(search!.text);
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

  getfav() async {
    listfav.clear();
    statesrequest = Statesrequest.loading;
    update();
    var response =
        await viewfavouritedata.get(myservcis.sharedPreferences.getInt("id")!);
    statesrequest = handlingdata(response);
    if (statesrequest == Statesrequest.success) {
      if (response["status"] == "success") {
        List responsebody = response["data"];
        listfav
            .addAll(responsebody.map((e) => ViewprodcationModel.fromJson(e)));
        Get.toNamed(Pagename.favourite, arguments: {
          "fav": listfav,
        });
      } else {
        Get.toNamed(Pagename.favourite);
      }
    } else {
      statesrequest = Statesrequest.failur;
    }
    update();
  }

  selectstoreuser() async {
    data.clear();
    statesrequest = Statesrequest.loading;
    update();
    var response =
        await viewstoredata.get(3.toString(), province!, city!, product!);
    statesrequest = handlingdata(response);
    if (statesrequest == Statesrequest.success) {
      if (response["status"] == "success") {
        List responselist = response["data"];
        data.addAll(responselist.map((e) => StoreModel.fromJson(e)));
        print(data);
      } else {
        Get.snackbar("97".tr, "98".tr, backgroundColor: Appcolor.thirdcolor);
        print(1);
      }
    } else {
      statesrequest = Statesrequest.failur;
    }
    update();
  }

  getoffer() async {
    offer.clear();
    statesrequest = Statesrequest.loading;
    update();
    var response = await offerdata.get(
        myservcis.sharedPreferences.getInt("id").toString(),
        product.toString(),
        country.toString(),
        province.toString(),
        city.toString());
    statesrequest = handlingdata(response);
    if (statesrequest == Statesrequest.success) {
      if (response["status"] == "success") {
        List responsebody = response["data"];
        print(responsebody);
        offer.addAll(responsebody.map((e) => ViewprodcationModel.fromJson(e)));

        Get.toNamed(Pagename.offer, arguments: {"offer": offer});
      } else {
        Get.toNamed(Pagename.offer);
      }
    } else {
      statesrequest = Statesrequest.failur;
    }
    update();
  }

  logout() {
    myservcis.sharedPreferences.clear();
    //    googleSignIn.disconnect();
    Get.offAllNamed(Pagename.login);
    myservcis.sharedPreferences.setString("bording", "done");
  }

  goToChangeLanguage() {
    Get.toNamed(Pagename.language);
  }

  goToProfile() {
    Get.toNamed(Pagename.profile);
  }

  goTohome() {
    Get.toNamed(Pagename.home);
  }

  goToBasket() {
    Get.toNamed(Pagename.billbuyer);
  }

  goToStoreFollow() {
    Get.toNamed(Pagename.storefollow);
  }

  goToproductionview(StoreModel data2) {
    // myservcis.sharedPreferences.setInt("storeid", data2.id!);
    // myservcis.sharedPreferences.setString("sellername", data2.personName!);
    // myservcis.sharedPreferences.setInt("sellernumber", data2.phoneNumber!);
    // myservcis.sharedPreferences.setString("sellerstreet", data2.street!);

    Get.toNamed("/production/${data2.nameEn}", arguments: {"data2": data2});
  }

  contactus() {
    Get.defaultDialog(title: "156".tr, middleText: "01141693891");
  }

  gotosendmessage() {
    Get.toNamed(Pagename.chatpage);
  }

  getstorecatagries(int id) async {
    data.clear();
    statesrequest = Statesrequest.loading;
    update();
    var response = await storeCatagriesdata.get(id);
    statesrequest = handlingdata(response);
    if (statesrequest == Statesrequest.success) {
      if (response["status"] == "success") {
        List responsebody = response["data"];
        data.addAll(responsebody.map((e) => StoreModel.fromJson(e)));
      }
    } else {
      statesrequest = Statesrequest.failur;
    }
    update();
  }

  gotofirstpage() {
    if (myservcis.sharedPreferences.getInt("id") == null) {
      Get.offNamed(Pagename.mainpage);
    }else{
   myservcis.sharedPreferences.setString("1", "home");
      Get.offNamed(Pagename.firstpage);
    }
  }
}
