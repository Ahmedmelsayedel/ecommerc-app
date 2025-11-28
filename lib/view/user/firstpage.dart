import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_builder/responsive_builder.dart';

import 'package:souq_elbalad/class/handlingdataview.dart';
import 'package:souq_elbalad/controller/user/favouritecontorller.dart';
import 'package:souq_elbalad/controller/mainpagefolder/firstpagecontroller.dart';
import 'package:souq_elbalad/widget/cardproductionfirstpage.dart';
import 'package:souq_elbalad/widget/cardstoresearch.dart';

import 'package:souq_elbalad/widget/catagriesfirstpage.dart';
import 'package:souq_elbalad/widget/drawerstor.dart';
import 'package:souq_elbalad/widget/search.dart';
import 'package:souq_elbalad/widget/storeratehighcard.dart';
import 'package:souq_elbalad/widget/titlepage.dart';

class Firstpage extends StatelessWidget {
  const Firstpage({super.key});

  @override
  Widget build(BuildContext context) {
    Favouritecontorller fav = Get.put(Favouritecontorller());
    Get.put(Firstpagecontroller());

    return GetBuilder<Firstpagecontroller>(
        builder: (controller) => Handlingdataview(
            statesrequest: controller.statesrequest,
            widget: Scaffold(
              floatingActionButtonLocation:
                  FloatingActionButtonLocation.centerFloat,
              floatingActionButton: FloatingActionButton(
                backgroundColor: Colors.blue,
                onPressed: () {
                  controller.goTohome();
                },
                child: Icon(
                  Icons.location_on,
                  color: Colors.white,
                ),
              ),
              drawer: Drawer(
                child: Drawerstor(),
              ),
              appBar: AppBar(actions: [
                SizedBox(
                    width: getValueForScreenType<double>(
                      context: context,
                      mobile: 200,
                      tablet: 250,
                      desktop: 300,
                    ),
                    child: Appbarhome(
                        onPressedsearch: () {
                          controller.searchactive();
                        },
                        onChanged: (p0) {
                          controller.searchoff(p0);
                        },
                        mycontroller: controller.search,
                        hinttext: "1".tr)),
                SizedBox(
                  child: Padding(
                    padding: EdgeInsets.all(10),
                    child: Text(
                      "Expansion",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: getValueForScreenType<double>(
                          context: context,
                          mobile: 15,
                          tablet: 20,
                          desktop: 20,
                        ),
                        color: Colors.white,
                      ),
                      textAlign: TextAlign.end,
                    ),
                  ),
                  width: getValueForScreenType<double>(
                    context: context,
                    mobile: 120,
                    tablet: 200,
                    desktop: 200,
                  ),
                ),
              ]),
              body: Container(
                color: Colors.white,
                  padding: EdgeInsets.all(15),
                  child: controller.issearch == false
                      ? ListView(
                          shrinkWrap: true,
                          children: [
                            SizedBox(
                              height: 30,
                            ),
                            Catagriesfirstpage(),
                            SizedBox(
                              height: 20,
                            ),
                            Titlepage(title: "202".tr),
                            SizedBox(
                              height: 20,
                            ),
                            SizedBox(
                              height: 300,
                              width: 300,
                              child: ListView.builder(
                                  scrollDirection: Axis.horizontal,
                                  shrinkWrap: true,
                                  reverse: true,
                                  itemCount: controller.data.length,
                                  itemBuilder: (context, index) {
                                    return Storeratehighcard(
                                        controller.data[index]);
                                  }),
                            ),
                            Titlepage(title: "201".tr),
                            GridView.builder(
                                reverse: true,
                                itemCount: controller.toppaylist.length,
                                shrinkWrap: true,
                                physics: NeverScrollableScrollPhysics(),
                                gridDelegate:
                                    SliverGridDelegateWithFixedCrossAxisCount(
                                        crossAxisCount:
                                            getValueForScreenType<int>(
                                  context: context,
                                  mobile: 1,
                                  tablet: 2,
                                  desktop: 3,
                                )),
                                itemBuilder: (context, index) {
                                  if (controller.toppaylist.isNotEmpty) {
                                    fav.isfavourite[controller.toppaylist[index]
                                        .id] = controller.toppaylist[index].fav;

                                    return Cardproductionfirstpage(
                                        viewprodcationModel:
                                            controller.toppaylist[index]);
                                  } else {
                                    return const Text("no data");
                                  }
                                })
                          ],
                        )
                      : ListView.builder(
                          itemCount: controller.searchdatalist.length,
                          itemBuilder: (context, index) {
                            return Cardstoresearch(
                                storeModel: controller.searchdatalist[index]);
                          })),
            )));
  }
}
