

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:souq_elbalad/class/pagename.dart';

import 'package:souq_elbalad/data/prodcutions.dart';
import 'package:souq_elbalad/funcation/handlingdata.dart';
import 'package:souq_elbalad/funcation/imagefile.dart';
import 'package:souq_elbalad/funcation/statesrequest.dart';
import 'package:souq_elbalad/servcis/myservcis.dart';

class Addproductaioncontroller extends GetxController {
  int? sort;
  int? country;
  int? province;
  int? city;
  Myservcis myservcis = Get.find();
 // Showstorecontroller showstorecontroller = Get.put(Showstorecontroller());
  int? id;
  GlobalKey<FormState> formstate = GlobalKey<FormState>();

  Statesrequest statesrequest = Statesrequest.none;
  late TextEditingController namear;
  late TextEditingController nameen;
  late TextEditingController size;
  late TextEditingController price;
  late TextEditingController discount;
  late TextEditingController anotherdetails;
  late TextEditingController count;
  Addproductionsdata addproductionsdata = Addproductionsdata(Get.find());
  @override
  void onInit() {
   sort = myservcis.sharedPreferences.getInt("sort1");
    country = myservcis.sharedPreferences.getInt("country1");
    province = myservcis.sharedPreferences.getInt("province1");
    city = myservcis.sharedPreferences.getInt("city1");
    id = myservcis.sharedPreferences.getInt("store1");
    
    namear = TextEditingController();
    nameen = TextEditingController();
    size = TextEditingController();
    price = TextEditingController();
    discount = TextEditingController();
    anotherdetails = TextEditingController();
    count = TextEditingController();
    super.onInit();
  }

  PlatformFile? files;
  choosefile() async {
    files = await fileUploadImage();
    print("////////////////////////////$files");
    update();
  }

  addproduction() async {
    if (formstate.currentState!.validate()) {
      if (files == null) return Get.snackbar("80".tr, "90".tr);
      print("==============start");
      statesrequest = Statesrequest.loading;
      update();
      var response = await addproductionsdata.add(
          nameen.text,
          namear.text,
          price.text,
          anotherdetails.text,
          size.text,
        
          sort.toString(),
          count.text,
          country.toString(),
          province.toString(),
          city.toString(),
          id.toString(),
          myservcis.sharedPreferences.getInt("id")!,
          files!);
      statesrequest = handlingdata(response);
      print("==================================end");
      if (statesrequest == Statesrequest.success) {
        if (response["status"] == "success") {
          Get.offAllNamed(Pagename.viewproducation, arguments: {"storeid": id});
         // showstorecontroller.viewproducations(id!);
        }
      } else {
        statesrequest = Statesrequest.failur;
      }
    }
    update();
  }
}
