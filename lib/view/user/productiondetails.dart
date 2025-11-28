import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:souq_elbalad/class/handlingdataview.dart';
import 'package:souq_elbalad/controller/seller/productionsellercontorller.dart';
import 'package:souq_elbalad/widget/elevated.dart';
import 'package:souq_elbalad/widget/productiondetailswidget.dart';


class Productiondetails extends StatelessWidget {
  const Productiondetails({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(Userproductiondetailscontroller());
    return GetBuilder<Userproductiondetailscontroller>(
        builder: (controller) => Handlingdataview(
            statesrequest: controller.statesrequest,
            widget: Scaffold(
              appBar: AppBar(),
                bottomNavigationBar:controller.type == false
          ? Elevated(
              text: "45".tr,
              onPressed: () {
             controller.viewprodcationModel!.count==0?controller.showsnakbart2():   controller.checkauthtoaddorder();
              },
            )
          : Elevated(
              text: "27".tr,
              onPressed: () {
                controller.goToUpdateProducations(controller.viewprodcationModel!);
              },
            ),
                body:Container(
                  color: Colors.white,
                      padding: const EdgeInsets.all(15),
                      child: ListView(children: [
                        Productiondetailswidget(
                            viewprodcationModel: controller.viewprodcationModel!)
                      ])),
                )));
  }
}
