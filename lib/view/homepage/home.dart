import 'package:drop_down_list/model/selected_list_item.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:souq_elbalad/class/dorpdownlist.dart';
import 'package:souq_elbalad/class/handlingdataview.dart';
import 'package:souq_elbalad/controller/user/homecontroller.dart';
import 'package:souq_elbalad/funcation/validate.dart';
import 'package:souq_elbalad/widget/elevated.dart';


class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(Homecontroller());

    return GetBuilder<Homecontroller>(
        builder: (homecontroller) => Handlingdataview(
              statesrequest: homecontroller.statesrequest,
              widget: Form(
                key: homecontroller.formstate,
                child: Scaffold(
                  appBar: AppBar(
                    title: Text("139".tr),
                  ),
                  drawerEnableOpenDragGesture: true,
                  // drawer: const Drawer(child: Drawerhome()),
                  body: Container(
                    color: Colors.white,
                    padding: const EdgeInsets.all(15),
                    child: ListView(
                      children: [
                     //   AppTextField(
                         //   validator: (val) {
                         ///     return valdator(val!, 2, 20, "");
                         //   },
                         //   onSelected: (List<dynamic> selectedList) {
                         //     SelectedListItem selectedListItem =
                         //         selectedList[0];
                         //     homecontroller.countryname.text =
                         //         selectedListItem.name;
                         //     homecontroller.countryid.text =
                         //         selectedListItem.value!;

                          //    homecontroller
                         //         .getprovince(selectedListItem.value!);
                              
                          //  },
                          //  textEditingController: homecontroller.countryname,
                          //  title: "3".tr,
                          //  hint: "4".tr,
                          //  data: homecontroller.countrylist,
                          //  textEditingControllerid: homecontroller.countryid),
                        AppTextField(
                            validator: (val) {
                              return valdator(val!, 2, 20, "");
                            },
                            onSelected: (List<dynamic> selectedList) {
                              SelectedListItem selectedListItem =
                                  selectedList[0];
                              homecontroller.provencename.text =
                                  selectedListItem.name;
                              homecontroller.provinceid.text =
                                  selectedListItem.value!;

                              homecontroller.getcity(selectedListItem.value!);
                         
                            },
                            textEditingController: homecontroller.provencename,
                            title: "5".tr,
                            hint: "6".tr,
                            data: homecontroller.provincelist,
                            textEditingControllerid: homecontroller.provinceid),
                        AppTextField(
                            validator: (val) {
                              return valdator(val!, 2, 20, "");
                            },
                            onSelected: (List<dynamic> selectedList) {
                              SelectedListItem selectedListItem =
                                  selectedList[0];
                              homecontroller.cityname.text =
                                  selectedListItem.name;
                              homecontroller.cityid.text =
                                  selectedListItem.value!;
                           
                            },
                            textEditingController: homecontroller.cityname,
                            title: "7".tr,
                            hint: "8".tr,
                            data: homecontroller.citylist,
                            textEditingControllerid: homecontroller.cityid),
                        AppTextField(
                            onSelected: (List<dynamic> selectedList) {
                              SelectedListItem selectedListItem =
                                  selectedList[0];
                              homecontroller.productname.text =
                                  selectedListItem.name;
                              homecontroller.productid.text =
                                  selectedListItem.value!;
                             
                            },
                            validator: (val) {
                              return valdator(val!, 2, 20, "");
                            },
                            textEditingController: homecontroller.productname,
                            title: "9".tr,
                            hint: "10".tr,
                            data: homecontroller.producttypelist,
                            textEditingControllerid: homecontroller.productid),
                        Elevated(
                          text: "1".tr,
                          onPressed: () {
                            homecontroller.goToviewstoreuser();
                          },
                        )
                      ],
                    ),
                  ),
                ),
              ),
            ));
  }
}
