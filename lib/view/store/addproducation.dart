
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_builder/responsive_builder.dart';
import 'package:souq_elbalad/class/appcolor.dart';
import 'package:souq_elbalad/class/handlingdataview.dart';
import 'package:souq_elbalad/controller/seller/addproductaioncontroller.dart';
import 'package:souq_elbalad/funcation/validate.dart';
import 'package:souq_elbalad/widget/elevated.dart';
import 'package:souq_elbalad/widget/textentername.dart';

class AddProducation extends StatelessWidget {
  const AddProducation({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(Addproductaioncontroller());

    return GetBuilder<Addproductaioncontroller>(
      builder: (controller) => Handlingdataview(
          statesrequest: controller.statesrequest,
          widget: Form(
            key: controller.formstate,
            child: Scaffold(
              appBar: AppBar(
                backgroundColor: Appcolor.scondcolor,
                title: Text("129".tr),
              ),
              body: Container(
                color: Colors.white,
                padding: const EdgeInsets.all(15),
                child: ListView(
                  children: [
                    Textformentername(
                      validator: (val) {
                        return valdator(val!, 3, 15, "username");
                      },
                      controller: controller.nameen,
                      hint: "35".tr,
                    ),
                    Textformentername(
                      validator: (val) {
                        return valdator(val!, 3, 15, "username");
                      },
                      controller: controller.namear,
                      hint: "36".tr,
                    ),
                    Textformentername(
                      validator: (val) {
                        return valdator(val!, 0, 15, "username");
                      },
                      controller: controller.size,
                      hint: "32".tr,
                    ),
                    Textformentername(
                      isnumber: true,
                      validator: (val) {
                        return valdator(val!, 0, 7, "price");
                      },
                      controller: controller.price,
                      hint: "34".tr,
                    ),
                    Textformentername(
                      isnumber: true,
                      validator: (val) {
                        return valdator(val!, 0, 7, "price");
                      },
                      controller: controller.count,
                      hint: "155".tr,
                    ),
                    Textformentername(
                        validator: (val) {
                          return valdator(val!, 3, 15, "username");
                        },
                        controller: controller.anotherdetails,
                        hint: "37".tr),
                  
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
                    Elevated(
                      text: "38".tr,
                      onPressed: () async {
                        controller.choosefile();
                      },
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    Elevated(
                      text: "39".tr,
                      onPressed: () {
                        controller.addproduction();
                      },
                    )
                  ],
                ),
              ),
            ),
          )),
    );
  }
}
