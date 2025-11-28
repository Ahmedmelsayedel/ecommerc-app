import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:responsive_builder/responsive_builder.dart';
import 'package:souq_elbalad/controller/user/addfavcontroller.dart';
import 'package:souq_elbalad/controller/user/billbuyercontroller.dart';
import 'package:souq_elbalad/controller/user/homescreencontroller.dart';
import 'package:souq_elbalad/controller/user/offercontroller.dart';
import 'package:souq_elbalad/controller/user/viewstoreusercontroller.dart';
import 'package:souq_elbalad/widget/bottombar.dart';

class Homescreen extends StatelessWidget {
  const Homescreen({super.key});
  @override
  Widget build(BuildContext context) {
    Get.put(Homescreencontroller());
    Viewstoreusercontroller storcontroller = Get.put(Viewstoreusercontroller());
    Offercontroller offercontroller = Get.put(Offercontroller());
    Addfavcontroller favcontroller = Get.put(Addfavcontroller());
    Billbuyercontroller billcontroller = Get.put(Billbuyercontroller());

    return GetBuilder<Homescreencontroller>(
        builder: (controller) => Scaffold(
              bottomNavigationBar: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: BottomAppBar(
                    child: // Your overflowing widget here

                        Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        ...List.generate(controller.page.length, (i) {
                          return Padding(
                            padding: EdgeInsets.symmetric(
                                horizontal: getValueForScreenType<double>(
                              context: context,
                              mobile: 3,
                              tablet: 30,
                              desktop: 70,
                            )),
                            child: Custommatrial(
                              onPressed: () {
                                print(i);
                                controller.changepage(i);

                                if (i == 0) {
                                  storcontroller.selectstoreuser();
                                  print("=================$i");
                                } else if (i == 1) {
                                  billcontroller.getbill();
                                  print("=================$i");
                                } else if (i == 3) {
                                  offercontroller.getoffer();
                                  print("=================$i");
                                } else if (i == 4) {
                                  favcontroller.getfavfuncation();
                                  print("=================$i");
                                }
                              },
                              text: controller.titlepage[i],
                              iconData: controller.iconpage[i],
                              active:
                                  i == controller.curnetpange ? true : false,
                            ),
                          );
                        }),
                      ],
                    ),
                  )),
              body: controller.page.elementAt(controller.curnetpange),
            ));
  }
}
