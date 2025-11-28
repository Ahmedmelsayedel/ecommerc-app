import 'dart:ui';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_builder/responsive_builder.dart';

import 'package:souq_elbalad/class/appcolor.dart';
import 'package:souq_elbalad/class/linkip.dart';
import 'package:souq_elbalad/controller/seller/showstorecontroller.dart';

import 'package:souq_elbalad/model/storemodel.dart';
import 'package:souq_elbalad/widget/textbuttonaccount.dart';

class Storeseller extends GetView<Showstorecontroller> {
  final StoreModel storeModel;

  const Storeseller({
    super.key,
    required this.storeModel,
  });
  @override
  Widget build(BuildContext context) {
    return InkWell(
        onTap: () {
          controller.goToshowproduction(
            storeModel.nameEn!,
              storeModel.id!,
              storeModel.porductTypeId!,
              storeModel.countryId!,
              storeModel.provinceId!,
              storeModel.cityId!);
          
        },
        child: Column(
          children: [
            Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Expanded(
                  flex: 2,
                  child: InkWell(
                      onTap: () {
                        controller.goToSetting(storeModel);
                      },
                      child: CircleAvatar(
                          radius: getValueForScreenType<double>(
                            context: context,
                            mobile: 40,
                            tablet: 50,
                            desktop: 100,
                          ),
                          backgroundColor: Colors.black,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(
                                getValueForScreenType<double>(
                              context: context,
                              mobile: 40,
                              tablet: 50,
                              desktop: 100,
                            )),
                            child: storeModel.image != null
                                ? CachedNetworkImage(
                                    imageUrl:
                                        "${Linkip.storelogo}/${storeModel.image}",
                                    height: getValueForScreenType<double>(
                                      context: context,
                                      mobile: 80,
                                      tablet: 100,
                                      desktop: 200,
                                    ),
                                    width: getValueForScreenType<double>(
                                      context: context,
                                      mobile: 80,
                                      tablet: 100,
                                      desktop: 200,
                                    ),
                                    fit: BoxFit.cover,
                                  )
                                : Image.asset("image/icon/profile.png"),
                          )))),
              Expanded(
                flex: 5,
                child: Container(
                  padding: EdgeInsets.only(
                      left: getValueForScreenType<double>(
                        context: context,
                        mobile: 20,
                        tablet: 20,
                        desktop: 40,
                      ),
                      right: getValueForScreenType<double>(
                        context: context,
                        mobile: 50,
                        tablet: 20,
                        desktop: 40,
                      ),
                      top: getValueForScreenType<double>(
                        context: context,
                        mobile: 30,
                        tablet: 40,
                        desktop: 60,
                      )),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        storeModel.nameAr!,
                        style: TextStyle(
                          fontSize: getValueForScreenType<double>(
                            context: context,
                            mobile: 17,
                            tablet: 17,
                            desktop: 30,
                          ),
                          color: Appcolor.appcolor,
                        ),
                      ),
                      Text(
                        controller.deliverytype(storeModel.delivery!),
                        style: const TextStyle(color: Colors.green),
                      ),
                    ],
                  ),
                ),
              ),
              Column(
                children: [
                  Container(
                      padding: EdgeInsets.only(
                          top: getValueForScreenType<double>(
                            context: context,
                            mobile: 30,
                            tablet: 40,
                            desktop: 60,
                          ),
                          bottom: getValueForScreenType<double>(
                            context: context,
                            mobile: 5,
                            tablet: 10,
                            desktop: 20,
                          )),
                      child: SubmenuButton(
                        menuChildren: [
                          Textbuttonaccount(
                            title: "113".tr,
                            onPressed: () {
                              controller.goToSetting(storeModel);
                            },
                            color: Colors.blue,
                          ),
                          Textbuttonaccount(
                            title: "28".tr,
                            onPressed: () {
                              controller.showdilogstore(
                                  storeModel.id!,
                                  storeModel.image == null
                                      ? "image.jpg"
                                      : storeModel.image);
                            },
                            color: Colors.blue,
                          )
                        ],
                        child: Text("..."),
                      )),
                  if (storeModel.rate != 0)
                    Row(
                      children: [
                        Text("${storeModel.rate}"),
                        const Icon(
                          Icons.star,
                          color: Color.fromARGB(255, 180, 163, 3),
                        ),
                      ],
                    )
                ],
              )
            ]),
            const Divider()
          ],
        ));
  }
}
