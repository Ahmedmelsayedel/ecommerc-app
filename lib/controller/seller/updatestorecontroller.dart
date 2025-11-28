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
import 'package:souq_elbalad/model/storemodel.dart';
import 'package:souq_elbalad/servcis/myservcis.dart';

class Updatestorecontroller extends GetxController {
  StoreModel? storeModel;
  Myservcis myservcis = Get.find();
  String type = "";
  GlobalKey<FormState> formstate = GlobalKey<FormState>();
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
  Updatestoredata updatestoredata = Updatestoredata(Get.find());

  late TextEditingController countryname;
  late TextEditingController idcountry;
  late TextEditingController provencename;
  late TextEditingController idprovince;
  late TextEditingController cityname;
  late TextEditingController idcity;
  late TextEditingController productname;
  late TextEditingController idproduct;
  late TextEditingController name;
  late TextEditingController phone;

  late TextEditingController storename;

  late TextEditingController storenamearabic;
  late TextEditingController street;

  @override
  void onInit() {
    countryname = TextEditingController();
    idcountry = TextEditingController();
    provencename = TextEditingController();
    idprovince = TextEditingController();
    cityname = TextEditingController();
    idcity = TextEditingController();
    productname = TextEditingController();
    idproduct = TextEditingController();
    storename = TextEditingController();
    storenamearabic = TextEditingController();
    name = TextEditingController();
    phone = TextEditingController();
    street = TextEditingController();
    storeModel = Get.arguments["store"];
    countryname.text = storeModel!.countryName!;
    productname.text = storeModel!.productname!;
    provencename.text = storeModel!.provinceName!;
    cityname.text = storeModel!.cityName!;
    storename.text = storeModel!.nameEn!;
    storenamearabic.text = storeModel!.nameAr!;
    name.text = storeModel!.personName!;
    phone.text = storeModel!.phoneNumber!.toString();
    type = storeModel!.delivery.toString();
    idcity.text = storeModel!.cityId.toString();
    idcountry.text = storeModel!.countryId.toString();
    idprovince.text = storeModel!.provinceId.toString();
    idproduct.text = storeModel!.porductTypeId.toString();
    street.text = storeModel!.street!;
    // getcountry();
    getprovince(3.toString());
    getproduct();

    super.onInit();
  }

  getcountry() async {
    statesrequest = Statesrequest.loading;

    var response = await countrydata.country();
    statesrequest = handlingdata(response);
    if (statesrequest == Statesrequest.success) {
      if (response["status"] == "success") {
        List responsemap = response["data"];
        country.addAll(responsemap.map((e) => CountryModel.fromJson(e)));
        for (int i = 0; i < country.length; i++) {
          countrylist.add(SelectedListItem(
              name: country[i].nameEn!, value: country[i].id.toString()));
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

    var response = await porvincedata.country(id);
    statesrequest = handlingdata(response);
    if (statesrequest == Statesrequest.success) {
      if (response["status"] == "success") {
        List responselist = response["data"];
        province.addAll(responselist.map((e) => ProvinceModel.fromJson(e)));
        for (int i = 0; i < province.length; i++) {
          provincelist.add(SelectedListItem(
              name: province[i].nameEn!, value: province[i].id.toString()));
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

    var response = await citydata.country(id);
    statesrequest = handlingdata(response);
    if (statesrequest == Statesrequest.success) {
      if (response["status"] == "success") {
        List responselist = response["data"];
        city.addAll(responselist.map((e) => CityModel.fromJson(e)));
        for (int i = 0; i < city.length; i++) {
          citylist.add(SelectedListItem(
              name: city[i].nameEn!, value: city[i].id.toString()));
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

    var response = await prodcuttypedata.type();
    statesrequest = handlingdata(response);
    if (statesrequest == Statesrequest.success) {
      if (response["status"] == "success") {
        List responsemap = response["data"];
        producttype.addAll(responsemap.map((e) => ProductModel.fromJson(e)));
        for (int i = 0; i < producttype.length; i++) {
          producttypelist.add(SelectedListItem(
              name: producttype[i].nameEn!,
              value: producttype[i].id.toString()));
        }
      }
    } else {
      statesrequest = Statesrequest.failur;
    }

    update();
  }

  updatestore() async {
    if (formstate.currentState!.validate()) {
      statesrequest = Statesrequest.loading;
      var response = await updatestoredata.update(
          storename.text,
          storenamearabic.text,
          phone.text,
          3.toString(),
          name.text,
          idprovince.text,
          idcity.text,
          idproduct.text,
          type,
          countryname.text,
          provencename.text,
          cityname.text,
          productname.text,
          storeModel!.id.toString(),
          street.text);
      statesrequest = handlingdata(response);
      if (statesrequest == Statesrequest.success) {
        if (response["status"] == "success") {
          Get.offAllNamed(Pagename.showstore);
          Get.snackbar("116".tr, "117".tr);
        }
      } else {
        statesrequest = Statesrequest.failur;
      }
    }
    update();
  }
}
