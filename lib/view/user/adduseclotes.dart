import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_builder/responsive_builder.dart';
import 'package:souq_elbalad/controller/mainpagefolder/addusedclothescontroller.dart';
import 'package:souq_elbalad/funcation/validate.dart';
import 'package:souq_elbalad/widget/elevated.dart';
import 'package:souq_elbalad/widget/textentername.dart';

class Adduseclotes extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    Get.put(Addusedclothescontroller());
    return GetBuilder<Addusedclothescontroller>(
        builder: (controller) => Scaffold(
              appBar: AppBar(
                title: Text("204".tr),
              ),
              body: Form(
                key: controller.formstate,
                child: Container(
                  color: Colors.white,
                  padding: EdgeInsets.all(15),
                  child: ListView(
                    children: [
                      Textformentername(
                          controller: controller.phone,
                          isnumber: true,
                          validator: (p0) {
                            return valdator(p0!, 10, 15, "phone");
                          },
                          hint: "205".tr),
                      Elevated(
                        text: "38".tr,
                        onPressed: () {
                          controller.choosefile();
                        },
                      ),
                      if (controller.files != null)
                        Image.memory(
                          Uint8List.fromList(controller.files!.bytes!),
                          width: getValueForScreenType<double>(
                            context: context,
                            mobile: double.infinity,
                            tablet: double.infinity,
                            desktop: double.infinity,
                          ),
                          height: getValueForScreenType<double>(
                            context: context,
                            mobile: 500,
                            tablet: 600,
                            desktop: 800,
                          ),
                          fit: BoxFit.cover,
                        ),
                      SizedBox(
                        height: 20,
                      ),
                      Elevated(
                        text: "206".tr,
                        onPressed: () {
                          controller.usedclothed();
                        },
                      )
                    ],
                  ),
                ),
              ),
            ));
  }
}
