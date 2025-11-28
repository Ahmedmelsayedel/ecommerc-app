import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:souq_elbalad/class/pagename.dart';
import 'package:souq_elbalad/data/prodcutions.dart';
import 'package:souq_elbalad/funcation/handlingdata.dart';
import 'package:souq_elbalad/funcation/statesrequest.dart';

class AddDiscountcontroller extends GetxController {
  Statesrequest statesrequest = Statesrequest.none;
  AddDiscountdata addDiscountdata = AddDiscountdata(Get.find());
  GlobalKey<FormState> formstate = GlobalKey<FormState>();
  late TextEditingController discount;
  int? id;
  @override
  void onInit() {
    id = Get.arguments["id"];
    discount = TextEditingController();

    super.onInit();
  }

  addDiscount() async {
    if (formstate.currentState!.validate()) {
      print(id);
      statesrequest = Statesrequest.loading;
      update();
      var response = await addDiscountdata.add(id!, discount.text);
      statesrequest = handlingdata(response);
      if (statesrequest == Statesrequest.success) {
        if (response["status"] == "success") {
          Get.offAllNamed(Pagename.viewproducation);
          Get.snackbar("171".tr, "172".tr);
        } else {
          Get.offAllNamed(Pagename.viewproducation);
        }
      } else {
        statesrequest = Statesrequest.failur;
        ;
      }
    }
    update();
  }
}
