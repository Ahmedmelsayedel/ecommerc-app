import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:souq_elbalad/controller/seller/changenumberpaycontroller.dart';
import 'package:souq_elbalad/funcation/validate.dart';
import 'package:souq_elbalad/widget/elevated.dart';
import 'package:souq_elbalad/widget/textentername.dart';

class ChangNumberPay extends StatelessWidget {
  const ChangNumberPay({super.key});
  @override
  Widget build(BuildContext context) {
    Changenumberpaycontroller controller = Get.put(Changenumberpaycontroller());
    return Scaffold(
      appBar: AppBar(),
      body: Form(
        key: controller.formstate,
        child: Container(
          color: Colors.white,
          padding: EdgeInsets.all(15),
          child: ListView(
            children: [
              Textformentername(
                isnumber: true,
                  validator: (val) {
                    return valdator(val!, 3, 15, "phone");
                  },
                  controller: controller.number,
                  hint: "181".tr),
              Elevated(
                text: "178".tr,
                onPressed: () {
                  controller.changenumberpay();
                },
              )
            ],
          ),
        ),
      ),
    );
  }
}
