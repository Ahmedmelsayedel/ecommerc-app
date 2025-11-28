import 'package:drop_down_list/model/selected_list_item.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:souq_elbalad/class/appcolor.dart';
import 'package:souq_elbalad/class/dorpdownlist.dart';
import 'package:souq_elbalad/class/handlingdataview.dart';
import 'package:souq_elbalad/controller/seller/updatestorecontroller.dart';
import 'package:souq_elbalad/funcation/validate.dart';
import 'package:souq_elbalad/widget/elevated.dart';
import 'package:souq_elbalad/widget/textentername.dart';


class Updatestore extends StatelessWidget {
  const Updatestore({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(Updatestorecontroller());
    return GetBuilder<Updatestorecontroller>(
        builder: (controller) => Handlingdataview(
            statesrequest: controller.statesrequest,
            widget: Form(
              key: controller.formstate,
              child: Scaffold(
                appBar: AppBar(
                 
                ),
                body: Container(
                  color: Colors.white,
                  padding: const EdgeInsets.all(15),
                  child: ListView(
                    children: [
                   //   AppTextField(
                       //   validator: (val) {
                      //      return valdator(val!, 2, 20, "");
                     //     },
                     //     onSelected: (List<dynamic> selectedList) {
                     //       SelectedListItem selectedListItem = selectedList[0];
                     //       controller.countryname.text = selectedListItem.name;
                     //       controller.idcountry.text = selectedListItem.value!;
//
                        //    controller.getprovince(selectedListItem.value!);
                        //  },
                        //  textEditingController: controller.countryname,
                        //  title: "3".tr,
                        //  hint: "4".tr,
                        //  data: controller.countrylist,
                        //  textEditingControllerid: controller.idcountry),
                      AppTextField(
                          validator: (val) {
                            return valdator(val!, 2, 20, "");
                          },
                          onSelected: (List<dynamic> selectedList) {
                            SelectedListItem selectedListItem = selectedList[0];
                            controller.provencename.text =
                                selectedListItem.name;
                            controller.idprovince.text =
                                selectedListItem.value!;

                            controller.getcity(selectedListItem.value!);
                          },
                          textEditingController: controller.provencename,
                          title: "5".tr,
                          hint: "6".tr,
                          data: controller.provincelist,
                          textEditingControllerid: controller.idprovince),
                      AppTextField(
                          validator: (val) {
                            return valdator(val!, 2, 20, "");
                          },
                          onSelected: (List<dynamic> selectedList) {
                            SelectedListItem selectedListItem = selectedList[0];
                            controller.cityname.text = selectedListItem.name;
                            controller.idcity.text = selectedListItem.value!;
                          },
                          textEditingController: controller.cityname,
                          title: "7".tr,
                          hint: "8".tr,
                          data: controller.citylist,
                          textEditingControllerid: controller.idcity),
                      AppTextField(
                          onSelected: (List<dynamic> selectedList) {
                            SelectedListItem selectedListItem = selectedList[0];
                            controller.productname.text = selectedListItem.name;
                            controller.idproduct.text = selectedListItem.value!;
                          },
                          validator: (val) {
                            return valdator(val!, 2, 20, "");
                          },
                          textEditingController: controller.productname,
                          title: "9".tr,
                          hint: "10".tr,
                          data: controller.producttypelist,
                          textEditingControllerid: controller.idproduct),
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
                      Textformentername(
                          controller: controller.name,
                          validator: (val) {
                           return valdator(val!, 2, 15, "username");
                          },
                          hint: "29".tr),
                      Textformentername(
                          isnumber: true,
                          controller: controller.phone,
                          validator: (val) {
                            return valdator(val!, 2, 15, "phone");
                          },
                          hint: "30".tr),
                      Padding(
                        padding: const EdgeInsets.only(
                          bottom: 15,
                        ),
                        child: Text(
                          "13".tr,
                          style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Appcolor.appcolor),
                        ),
                      ),
                      Column(
                        children: [
                          RadioListTile(
                              title: Text("14".tr),
                              value: "1",
                              groupValue: controller.type,
                              onChanged: (val) {
                                controller.changeval(val);
                              }),
                          RadioListTile(
                              title: Text("15".tr),
                              value: "0",
                              groupValue: controller.type,
                              onChanged: (val) {
                                controller.changeval(val);
                              }),
                        ],
                      ),
                      Elevated(
                        text: "27".tr,
                        onPressed: () {
                          controller.updatestore();
                        },
                      )
                    ],
                  ),
                ),
              ),
            )));
  }
}
