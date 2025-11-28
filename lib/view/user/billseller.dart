
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:souq_elbalad/class/appcolor.dart';
import 'package:souq_elbalad/class/handlingdataview.dart';
import 'package:souq_elbalad/controller/seller/billsellercontroller.dart';
import 'package:souq_elbalad/widget/cardbillseller.dart';


class BillSeller extends StatelessWidget {
  const BillSeller({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    Get.put(Billsellercontroller());

    return GetBuilder<Billsellercontroller>(
        builder: (controller) => Handlingdataview(
            statesrequest: controller.statesrequest,
            widget: Scaffold(
                appBar: AppBar(
                  title: Text("17".tr),
                  backgroundColor: Appcolor.scondcolor,
                  actions: [
                    IconButton(
                        onPressed: () {
                          controller.getarchieve();
                        },
                        icon: const Icon(Icons.archive_outlined))
                  ],
                ),
                body:  Container(
                  color: Colors.white,
                    padding: const EdgeInsets.all(15),
                    child: ListView.builder(
                      itemCount: controller.data.length,
                      itemBuilder: (context, index) {
                        return CardBillSeller(
                            billModel: controller.data[index]);
                      },
                    ),
                  ),
                )));
  }
}
