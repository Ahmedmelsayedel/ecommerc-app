import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:souq_elbalad/class/handlingdataview.dart';

import 'package:souq_elbalad/controller/user/viewstoreusercontroller.dart';
import 'package:souq_elbalad/widget/cardstoreview.dart';



class Viewstore extends StatelessWidget {
  const Viewstore({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    Get.put(Viewstoreusercontroller());
    return GetBuilder<Viewstoreusercontroller>(
        builder: (controller) => Handlingdataview(
              statesrequest: controller.statesrequest,
              widget: Scaffold(
                floatingActionButtonLocation:
                    FloatingActionButtonLocation.centerFloat,
                floatingActionButton: FloatingActionButton(
                  backgroundColor: Colors.blue,
                  onPressed: () {
                    controller.gotofirstpage();
                  },
                  child: const Icon(
                    Icons.home,
                    color: Colors.white,
                  ),
                ),
                appBar: AppBar(
           
                  actions: [
                     SizedBox(
                          width: 70,
                          child: IconButton(
                              onPressed: () {
                                controller.getoffer();
                              },
                              icon: Icon(Icons.local_offer))),
                   SizedBox(width: 10,),
                  
                ]),
                body: Container(
                  color: Colors.white,
                  padding: const EdgeInsets.all(15),
                  child: ListView.builder(
                    itemCount: controller.issearch == true
                        ? controller.searchdatalist.length
                        : controller.data.length,
                    itemBuilder: (context, index) {
                      return Cardstoreview(
                        storeModel: controller.issearch == true
                            ? controller.searchdatalist[index]
                            : controller.data[index],
                      );
                    },
                  ),
                ),
              ),
            ));
  }
}
