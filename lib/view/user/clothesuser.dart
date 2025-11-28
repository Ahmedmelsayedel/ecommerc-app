import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:souq_elbalad/class/handlingdataview.dart';
import 'package:souq_elbalad/class/pagename.dart';
import 'package:souq_elbalad/controller/mainpagefolder/selectuseclothecontroller.dart';
import 'package:souq_elbalad/widget/cardproductionusedcloth.dart';

class Clothesuse extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    Get.put(Selectuseclothecontroller());
    return GetBuilder<Selectuseclothecontroller>(
        builder: (controller) => Handlingdataview(
            statesrequest: controller.statesrequest,
            widget: Scaffold(
              floatingActionButtonLocation:
                  FloatingActionButtonLocation.centerFloat,
              floatingActionButton: FloatingActionButton(
                backgroundColor: Colors.blue,
                onPressed: () {
                  controller.gotoaddusedclothe();
                },
                child: Icon(
                  Icons.add,
                  color: Colors.white,
                ),
              ),
              appBar: AppBar(
                title: Text("203".tr),
              //  leading: IconButton(
              //    onPressed: () {
               //     Get.back();
                //  },
                //  icon: Icon(Icons.arrow_back),
              //  ),
                actions: [
                  IconButton(
                    icon: Icon(Icons.person),
                    onPressed: () {
                      controller.gotopersonusedclothe();
                    },
                  )
                ],
              ),
              body: Container(
                color: Colors.white,
                padding: EdgeInsets.all(15),
                child: ListView.builder(
                  itemCount: controller.data.length,
                  itemBuilder: (context, index) {
                    return Cardproductionusedcloth(
                        usedclotheModel: controller.data[index]);
                  },
                ),
              ),
            )));
  }
}
