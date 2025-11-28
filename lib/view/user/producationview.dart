import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:responsive_builder/responsive_builder.dart';

import 'package:souq_elbalad/class/handlingdataview.dart';
import 'package:souq_elbalad/class/pagename.dart';

import 'package:souq_elbalad/controller/user/favouritecontorller.dart';
import 'package:souq_elbalad/controller/user/userproductionviewcontroller.dart';

import 'package:souq_elbalad/model/producationsmodel.dart';

import 'package:souq_elbalad/widget/newcardproduction.dart';
import 'package:souq_elbalad/widget/stackproduction.dart';

class Producationview extends StatelessWidget {
  const Producationview({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(Userproductionviewcontroller());
    Favouritecontorller fav = Get.put(Favouritecontorller());
    //  Viewstoreusercontroller view = Get.put(Viewstoreusercontroller());

    return GetBuilder<Userproductionviewcontroller>(
        builder: (controller) => 
       // controller.myservcis.sharedPreferences.getInt("id")==null?Text(""):
        Handlingdataview(
            statesrequest: controller.statesrequest,
            widget: Scaffold(
              appBar: AppBar(
                actions: [
                  IconButton(
                      onPressed: () {
                        controller.copylink(context);
                      },
                      icon: Icon(Icons.copy))
                ],
              ),
              body: Hero(
                tag: "2",
                child: Container(
                  color: Colors.white,
                  padding: const EdgeInsets.all(15),
                  child: ListView(children: [
                    SizedBox(
                      height: 100,
                    ),
                    Stackproduction(),
                    Text(
                      "المنتجات ",
                      style:
                          TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: getValueForScreenType<int>(
                        context: context,
                        mobile: 1,
                        tablet: 2,
                        desktop: 3,
                      )),
                      itemCount: controller.datadetails.length,
                      itemBuilder: (context, index) {
                        if (controller.datadetails.isNotEmpty) {
                          fav.isfavourite[controller.datadetails[index]["id"]] =
                              controller.datadetails[index]["fav"] ?? false;

                          return Newcardproduction(
                              viewprodcationModel: ViewprodcationModel.fromJson(
                                  controller.datadetails[index]));
                        } else {
                          return const Text("no data");
                        }
                      },
                    )
                  ]),
                ),
              ),
            )));
  }
}

extension Numberparsing on String {
  int toInt() {
    int number = int.parse(this);
    return number;
  }
}
