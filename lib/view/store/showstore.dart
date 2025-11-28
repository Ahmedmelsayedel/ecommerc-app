import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:souq_elbalad/class/appcolor.dart';
import 'package:souq_elbalad/class/handlingdataview.dart';
import 'package:souq_elbalad/controller/seller/showstorecontroller.dart';
import 'package:souq_elbalad/widget/drawerhome.dart';
import 'package:souq_elbalad/widget/storeseller.dart';


class Showstore extends StatelessWidget {
  const Showstore({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(Showstorecontroller());

    return GetBuilder<Showstorecontroller>(
        builder: (controller) => Handlingdataview(
            statesrequest: controller.statesrequest,
            widget: Scaffold(
              drawer: const Drawer(child: Drawerhome(),),
              floatingActionButtonLocation:
                  FloatingActionButtonLocation.centerFloat,
              floatingActionButton: FloatingActionButton(
                onPressed: () {
                  controller.goToCreatStore();
                },
                backgroundColor: Appcolor.scondcolor,
                child: const Icon(
                  Icons.add,
                  color: Colors.white,
                ),
              ),
              appBar: AppBar(
                title: Text("127".tr),
              ),
              body: Container(
                color: Colors.white,
                padding: const EdgeInsets.all(15),
                child: ListView.builder(
                  itemCount: controller.data.length,
                  itemBuilder: (context, index) {
                    return Storeseller(storeModel: controller.data[index]);
                  },
                ),
              ),
            )));
  }
}
