import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_builder/responsive_builder.dart';
import 'package:souq_elbalad/class/handlingdataview.dart';
import 'package:souq_elbalad/controller/user/favouritecontorller.dart';

import 'package:souq_elbalad/controller/mainpagefolder/mainpagecontroller.dart';

import 'package:souq_elbalad/widget/cardproductionmain.dart';

import 'package:souq_elbalad/widget/catagriesmainpage.dart';

import 'package:souq_elbalad/widget/search.dart';
import 'package:souq_elbalad/widget/searchmain.dart';

import 'package:souq_elbalad/widget/stroehighratemain.dart';
import 'package:souq_elbalad/widget/titlepage.dart';

class MainPage extends StatelessWidget {
  const MainPage({super.key});

  @override
  Widget build(BuildContext context) {
    Favouritecontorller fav = Get.put(Favouritecontorller());
    Get.put(Mainpagecontroller());
    return GetBuilder<Mainpagecontroller>(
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
              appBar: AppBar(actions: [
                Expanded(
                  flex: getValueForScreenType<int>(
                    context: context,
                    mobile: 0,
                    tablet: 1,
                    desktop: 1,
                  ),
                  child: Row(
                    children: [
                      TextButton(
                          onPressed: () {
                            controller.login();
                          },
                          child: Text(
                            "61".tr,
                            style: TextStyle(color: Colors.white),
                          )),
                      Icon(Icons.login)
                    ],
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: SizedBox(
                      width: getValueForScreenType<double>(
                        context: context,
                        mobile: 150,
                        tablet: 250,
                        desktop: 250,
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
                ),
                Expanded(
                  flex: getValueForScreenType<int>(
                    context: context,
                    mobile: 0,
                    tablet: 1,
                    desktop: 1,
                  ),
                  child: SizedBox(
                    child: Padding(
                      padding: EdgeInsets.all(getValueForScreenType<double>(
                        context: context,
                        mobile: 5,
                        tablet: 10,
                        desktop: 10,
                      )),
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
                      mobile: 100,
                      tablet: 200,
                      desktop: 60,
                    ),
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
                            Catagriesmainpage(),
                            SizedBox(
                              height: 20,
                            ),
                            Titlepage(title: "202".tr),
                            SizedBox(
                              height: getValueForScreenType<double>(
                                context: context,
                                mobile: 10,
                                tablet: 20,
                                desktop: 20,
                              ),
                            ),
                            SizedBox(
                              height: getValueForScreenType<double>(
                                context: context,
                                mobile: 200,
                                tablet: 300,
                                desktop: 300,
                              ),
                              width: getValueForScreenType<double>(
                                context: context,
                                mobile: 200,
                                tablet: 300,
                                desktop: 300,
                              ),
                              child: ListView.builder(
                                  scrollDirection: Axis.horizontal,
                                  shrinkWrap: true,
                                  reverse: true,
                                  itemCount: controller.data.length,
                                  itemBuilder: (context, index) {
                                    return Stroehighratemain(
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

                                    return Cardproductionmain(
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
                            return Searchmain(
                                storeModel: controller.searchdatalist[index]);
                          })),
            )));
  }
}
