
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_builder/responsive_builder.dart';
import 'package:souq_elbalad/class/handlingdataview.dart';
import 'package:souq_elbalad/controller/seller/updateproducations.dart';
import 'package:souq_elbalad/funcation/validate.dart';
import 'package:souq_elbalad/widget/elevated.dart';
import 'package:souq_elbalad/widget/textentername.dart';




class UpdateProducations extends StatelessWidget {
  const UpdateProducations({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(Updateproducationscontroller());
    return GetBuilder<Updateproducationscontroller>(
      builder: (controller) => Handlingdataview(
          statesrequest: controller.statesrequest,
          widget: Form(
            key: controller.formstate,
            child: Scaffold(
              appBar: AppBar(
                title: Text("130".tr),
              ),
              body: Container(
                color: Colors.white,
                padding: const EdgeInsets.all(15),
                child: ListView(
                  children: [
                    Textformentername(
                      validator: (val) {
                      return valdator(val!, 2, 15, "username");
                      },
                      controller: controller.nameen,
                      hint: "35".tr,
                    ),
                    Textformentername(
                      validator: (val) {
                       return valdator(val!, 2, 15, "username");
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
                          return valdator(val!, 2, 15, "username");
                        },
                        controller: controller.anotherdetails,
                        hint: "37".tr),
                  
                    Elevated(
                      text: "38".tr,
                      onPressed: () {
                        controller.choosefile();
                      },
                    ),
                    const SizedBox(height: 30,),
                    if (controller.files != null)      Image.memory(
                        Uint8List.fromList(controller.files!.bytes!),
                        width: getValueForScreenType<double>(
                          context: context,
                          mobile: 25,
                          tablet: 70,
                          desktop: 50,
                        ),
                        height: getValueForScreenType<double>(
                          context: context,
                          mobile: 25,
                          tablet: 70,
                          desktop: 1000,
                        ),
                        fit: BoxFit.cover,
                      ),
                    Elevated(
                      text: "39".tr,
                      onPressed: () {
                        controller.updateprodcuations();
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
