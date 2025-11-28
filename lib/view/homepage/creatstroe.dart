import 'package:drop_down_list/model/selected_list_item.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:souq_elbalad/class/dorpdownlist.dart';
import 'package:souq_elbalad/class/handlingdataview.dart';
import 'package:souq_elbalad/controller/seller/creatstorecontroller.dart';
import 'package:souq_elbalad/funcation/validate.dart';
import 'package:souq_elbalad/widget/elevated.dart';
import 'package:souq_elbalad/widget/textentername.dart';



class Creatstroe extends StatelessWidget {
  const Creatstroe({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(Creatstorecontroller());
    return GetBuilder<Creatstorecontroller>(
        builder: (controller) => Handlingdataview(
            statesrequest: controller.statesrequest,
            widget: Form(
              key: controller.formstate,
              child: Scaffold(
                appBar: AppBar(
                  title: Text("126".tr),
                ),
                body: Container(
                  color: Colors.white,
                  padding: const EdgeInsets.all(15),
                  child: ListView(
                    children: [
                    //  AppTextField(
                        //  validator: (val) {
                        //    return valdator(val!, 2, 20, "");
                        //  },
                        ///  onSelected: (List<dynamic> selectedList) {
                         //   SelectedListItem selectedListItem = selectedList[0];
                        //    controller.name.text = selectedListItem.name;
                         //   controller.id.text = selectedListItem.value!;
//
                         //   controller.getprovince(selectedListItem.value!);
                        //  },
                        //  textEditingController: controller.name,
                        //  title: "3".tr,
                        //  hint: "4".tr,
                        //  data: controller.countrylist,
                        //  textEditingControllerid: controller.id),
                      AppTextField(
                          validator: (val) {
                            return valdator(val!, 2, 20, "");
                          },
                          onSelected: (List<dynamic> selectedList) {
                            SelectedListItem selectedListItem = selectedList[0];
                            controller.name2.text = selectedListItem.name;
                            controller.id2.text = selectedListItem.value!;

                            controller.getcity(selectedListItem.value!);
                          },
                          textEditingController: controller.name2,
                          title: "5".tr,
                          hint: "6".tr,
                          data: controller.provincelist,
                          textEditingControllerid: controller.id2),
                      AppTextField(
                          validator: (val) {
                            return valdator(val!, 2, 20, "");
                          },
                          onSelected: (List<dynamic> selectedList) {
                            SelectedListItem selectedListItem = selectedList[0];
                            controller.name3.text = selectedListItem.name;
                            controller.id3.text = selectedListItem.value!;
                          },
                          textEditingController: controller.name3,
                          title: "7".tr,
                          hint: "8".tr,
                          data: controller.citylist,
                          textEditingControllerid: controller.id3),
                      AppTextField(
                          onSelected: (List<dynamic> selectedList) {
                            SelectedListItem selectedListItem = selectedList[0];
                            controller.name4.text = selectedListItem.name;
                            controller.id4.text = selectedListItem.value!;
                          },
                          validator: (val) {
                            return valdator(val!, 2, 20, "");
                          },
                          textEditingController: controller.name4,
                          title: "9".tr,
                          hint: "10".tr,
                          data: controller.producttypelist,
                          textEditingControllerid: controller.id4),
                      Textformentername(
                          controller: controller.street,
                          validator: (val) {
                            return valdator(val!, 2, 20, "");
                          },
                          hint: "149".tr),
                      Textformentername(
                          controller: controller.storename,
                          validator: (val) {
                            return valdator(val!, 2, 15, "username");
                          },
                          hint: "11".tr),
                      Textformentername(
                          controller: controller.storenamearabic,
                          validator: (val) {
                            return valdator(val!, 2, 15, "username");
                          },
                          hint: "12".tr),
                      Column(
                        children: [
                          RadioListTile(
                              title: Text("150".tr),
                              value: "1",
                              groupValue: controller.type,
                              onChanged: (val) {
                                controller.changeval(val);
                              }),
                          RadioListTile(
                              title: Text("151".tr),
                              value: "0",
                              groupValue: controller.type,
                              onChanged: (val) {
                                controller.changeval(val);
                              }),
                        ],
                      ),
                      Elevated(
                        text: "2".tr,
                        onPressed: () {
                          controller.showdilogstore();
                        },
                      )
                    ],
                  ),
                ),
              ),
            )));
  }
}
