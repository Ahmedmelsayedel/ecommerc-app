import 'package:flutter/material.dart';

import 'package:get/get.dart';

import 'package:souq_elbalad/controller/seller/addDiscountcontroller.dart';
import 'package:souq_elbalad/funcation/validate.dart';
import 'package:souq_elbalad/widget/elevated.dart';
import 'package:souq_elbalad/widget/textentername.dart';

class AddDiscount extends StatelessWidget {
  const AddDiscount({super.key});
  @override
  Widget build(BuildContext context) {
    AddDiscountcontroller controller = Get.put(AddDiscountcontroller());
    return Scaffold(
      appBar: AppBar(
        title: Text("170".tr),
      ),
      body: Form(
        key: controller.formstate,
        child: Container(
          color: Colors.white,
          padding: EdgeInsets.all(15),
          child: ListView(
            children: [
             Textformentername(
                      validator: (val) {
                        return valdator(val!, 0, 7, "price");
                      },
                    controller: controller.discount,
                hint: "170".tr,
              ),
              Elevated(
                text: "170".tr,
                onPressed: () {
                  controller.addDiscount();
                },
              )
            ],
          ),
        ),
      ),
    );
  }
}
