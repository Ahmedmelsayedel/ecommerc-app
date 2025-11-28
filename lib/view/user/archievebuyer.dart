import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:souq_elbalad/class/handlingdataview.dart';
import 'package:souq_elbalad/controller/user/billbuyercontroller.dart';
import 'package:souq_elbalad/widget/cardbillbuyer.dart';



class Archievebuyer extends StatelessWidget {
  const Archievebuyer({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(Billbuyercontroller());
  
    return GetBuilder<Billbuyercontroller>(
        builder: (controller) => Handlingdataview(
            statesrequest: controller.statesrequest,
            widget: Scaffold(
              appBar: AppBar(
                title: Text("131".tr),
              ),
              body: Container(
                color: Colors.white,
                padding: const EdgeInsets.all(15),
                child: ListView.builder(
                    itemCount: controller.archievebuyer.length,
                    itemBuilder: (context, index) {
                      return CardBillBuyer(
                          billModel: controller.archievebuyer[index]);
                    }),
              ),
            )));
  }
}
