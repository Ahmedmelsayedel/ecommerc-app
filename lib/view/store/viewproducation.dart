import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:souq_elbalad/class/appcolor.dart';
import 'package:souq_elbalad/class/handlingdataview.dart';
import 'package:souq_elbalad/class/pagename.dart';

import 'package:souq_elbalad/controller/seller/viewproductioncontroller.dart';
import 'package:souq_elbalad/model/producationsmodel.dart';
import 'package:souq_elbalad/widget/cardproduction.dart';

class ViewProducation extends StatelessWidget {
  const ViewProducation({super.key});

  @override
  Widget build(BuildContext context) {
    Viewproductioncontroller controllerview =
        Get.put(Viewproductioncontroller());
    return GetBuilder<Viewproductioncontroller>(
        builder: (controller) => Handlingdataview(
            statesrequest: controller.statesrequest,
            widget: Scaffold(
                appBar: AppBar(
                  leading: IconButton(
                    onPressed: () {
                      Get.offNamed(Pagename.showstore);
                    },
                    icon: Icon(Icons.arrow_back),
                  ),
                  title: Text("128".tr),
                 
                ),
                floatingActionButtonLocation:
                    FloatingActionButtonLocation.centerFloat,
                floatingActionButton: FloatingActionButton(
                  onPressed: () {
                    controllerview.goToAddProductions();
                  },
                  backgroundColor: Appcolor.scondcolor,
                  child: const Icon(
                    Icons.add,
                    color: Colors.white,
                  ),
                ),
                body: Container(
                  color: Colors.white,
                    padding: const EdgeInsets.all(15),
                    child: ListView.builder(
                      itemCount: controller.datadetails.length,
                      itemBuilder: (context, index) {
                        return Cardproduction(
                          producaionModel: ViewprodcationModel.fromJson(
                              controller.datadetails[index]),
                        );
                      },
                    )))));
  }
}
