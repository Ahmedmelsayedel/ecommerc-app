import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:souq_elbalad/class/pagename.dart';

import 'package:souq_elbalad/data/prodcutions.dart';
import 'package:souq_elbalad/funcation/handlingdata.dart';
import 'package:souq_elbalad/funcation/imagefile.dart';
import 'package:souq_elbalad/funcation/statesrequest.dart';
import 'package:souq_elbalad/model/producationsmodel.dart';

class Updateproducationscontroller extends GetxController {
  // Showstorecontroller showstorecontroller = Get.put(Showstorecontroller());
  ViewprodcationModel? viewprodcationModel;
  Updateproductionsdata updateproductionsdata =
      Updateproductionsdata(Get.find());

  GlobalKey<FormState> formstate = GlobalKey<FormState>();

  Statesrequest statesrequest = Statesrequest.none;
  late TextEditingController namear;
  late TextEditingController nameen;
  late TextEditingController size;
  late TextEditingController price;
  late TextEditingController discount;
  late TextEditingController anotherdetails;
  late TextEditingController count;

  @override
  void onInit() {
    namear = TextEditingController();
    nameen = TextEditingController();
    size = TextEditingController();
    price = TextEditingController();
    discount = TextEditingController();
    anotherdetails = TextEditingController();
    count = TextEditingController();
    viewprodcationModel = Get.arguments["producations"];
    namear.text = viewprodcationModel!.nameAr!;
    nameen.text = viewprodcationModel!.nameEn!;
    size.text = viewprodcationModel!.sizeType.toString();
    price.text = viewprodcationModel!.price.toString();
    discount.text = viewprodcationModel!.discount.toString();
    anotherdetails.text = viewprodcationModel!.anotherDetails.toString();
    count.text = viewprodcationModel!.count.toString();
    super.onInit();
  }

  PlatformFile? files;
  choosefile() async {
    files = await fileUploadImage();
    update();
  }

  // chooserCamera() async {
  //  files = await imageUploadCamera();
  //  update();
  // }

  chooseImage() {
    Get.bottomSheet(
        backgroundColor: Colors.white,
        SizedBox(
          height: 150,
          width: double.infinity,
          child: Column(
            children: [
              Text(
                "87".tr,
                style: const TextStyle(fontSize: 20),
              ),
              TextButton(
                  onPressed: () {
                    //   chooserCamera();
                  },
                  child: Text(
                    "88".tr,
                    style: const TextStyle(fontSize: 15),
                  )),
              TextButton(
                  onPressed: () {
                    //  choosefile();
                  },
                  child: Text(
                    "89".tr,
                    style: const TextStyle(fontSize: 15),
                  )),
            ],
          ),
        ));
  }

  updateprodcuations() async {
    if (formstate.currentState!.validate()) {
      statesrequest = Statesrequest.loading;
      update();
      var response = await updateproductionsdata.add(
          nameen.text,
          namear.text,
          price.text,
          anotherdetails.text,
          size.text,
          count.text,
          viewprodcationModel!.id.toString(),
          viewprodcationModel!.imageName!,
          files);
      statesrequest = handlingdata(response);
      if (statesrequest == Statesrequest.success) {
        if (response["status"] == "success") {
            Get.offAllNamed(Pagename.viewproducation,
               arguments: {"id": viewprodcationModel!.storeId!});
        //  Get.offAllNamed(Pagename.showstore);
         
          //  showstorecontroller.viewproducations(viewprodcationModel!.storeId!);
        }
      } else {
        statesrequest = Statesrequest.failur;
      }
    }
    update();
  }
}
