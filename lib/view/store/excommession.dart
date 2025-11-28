import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:souq_elbalad/class/handlingdataview.dart';
import 'package:souq_elbalad/controller/seller/excommessioncontroller.dart';

import 'package:souq_elbalad/widget/elevated.dart';
import 'package:souq_elbalad/widget/rowprofile.dart';

class ExCommession extends StatelessWidget {
  const ExCommession({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(Excommessioncontroller());
    return GetBuilder<Excommessioncontroller>(
        builder: (controller) => Handlingdataview(
            statesrequest: controller.statesrequest,
            widget: Scaffold(
              appBar: AppBar(),
              body: Container(
                color: Colors.white,
                padding: EdgeInsets.all(15),
                child: ListView(
                  children: [
                    Rowprofile(
                        icon: Icons.person,
                        name: "21".tr,
                        body:
                            "${controller.myservcis.sharedPreferences.getString("name")}"),
                    Rowprofile(
                        icon: Icons.done,
                        name: "182".tr,
                        body: "${controller.commssion!.countorder}"),
                    Rowprofile(
                        icon: Icons.receipt,
                        name: "185".tr,
                        body: "${controller.commssion!.totalprice}"),
                    Rowprofile(
                        icon: Icons.present_to_all_sharp,
                        name: "183".tr,
                        body: "${controller.commssion!.commession}"),
                    Rowprofile(
                        icon: Icons.online_prediction,
                        name: "186".tr,
                        body: controller.statuspay(controller.commssion!.pay!)),
                    Elevated(
                      text: "184".tr,
                      onPressed: () {
                        controller.showdilog();
                      },
                    )
                  ],
                ),
              ),
            )));
  }
}
