import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:souq_elbalad/class/handlingdataview.dart';
import 'package:souq_elbalad/controller/user/userdetailscontroller.dart';
import 'package:souq_elbalad/funcation/validate.dart';
import 'package:souq_elbalad/widget/elevated.dart';
import 'package:souq_elbalad/widget/rowresetwidget.dart';
import 'package:souq_elbalad/widget/textentername.dart';


class DetailsUser extends StatelessWidget {
  const DetailsUser({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(Userdetailscontroller());
    return GetBuilder<Userdetailscontroller>(
        builder: (controller) => Handlingdataview(
            statesrequest: controller.statesrequest,
            widget: Scaffold(
              appBar: AppBar(),
              body: Form(
                key: controller.formstate,
                child: Container(
                  color: Colors.white,
                  padding: const EdgeInsets.all(15),
                  child: ListView(
                    children: [
                      const SizedBox(
                        height: 25,
                      ),
                      Textformentername(
                        controller: controller.name,
                        validator: (p0) {
                          return valdator(p0!, 3, 15, "username");
                        },
                        hint: "46".tr,
                      ),
                      Textformentername(
                          controller: controller.phone,
                          isnumber: true,
                          validator: (val) {
                            return valdator(val!, 3, 15, "phone");
                          },
                          hint: "47".tr),
                      Textformentername(
                          controller: controller.adress,
                          validator: (p0) {
                            return valdator(p0!, 5, 25, "adress");
                          },
                          hint: "48".tr),
                      const SizedBox(
                        height: 15,
                      ),
                      RowResetWidget(
                          title: "155".tr, body: "${controller.count}"),
                      RowResetWidget(
                          title: "51".tr,
                          body: "${controller.priceafterdicount}"),
                      const SizedBox(
                        height: 15,
                      ),
                      Elevated(
                        text: "49".tr,
                        onPressed: () {
                          controller.addOrder();
                        },
                      )
                    ],
                  ),
                ),
              ),
            )));
  }
}
