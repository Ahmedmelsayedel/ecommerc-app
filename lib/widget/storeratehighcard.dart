import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:responsive_builder/responsive_builder.dart';
import 'package:souq_elbalad/class/linkip.dart';
import 'package:souq_elbalad/controller/mainpagefolder/firstpagecontroller.dart';
import 'package:souq_elbalad/model/storemodel.dart';

class Storeratehighcard extends GetView<Firstpagecontroller> {
  final StoreModel storeModel;
  const Storeratehighcard(this.storeModel, {super.key});
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        controller.gotoviewproduction(storeModel);
      },
      child: Row(
        children: [
          Container(
              decoration: BoxDecoration(
                  color: Color.fromARGB(255, 219, 221, 219),
                  borderRadius: BorderRadius.circular(15)),
              height: getValueForScreenType<double>(
                context: context,
                mobile: 200,
                tablet: 250,
                desktop: 250,
              ),
              width: getValueForScreenType<double>(
                context: context,
                mobile: 200,
                tablet: 200,
                desktop: 200,
              ),
              child: Column(children: [
                SizedBox(
                  height: 10,
                ),
                CircleAvatar(
                    maxRadius: getValueForScreenType<double>(
                      context: context,
                      mobile: 40,
                      tablet: 50,
                      desktop: 70,
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(50),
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
                    )),
                SizedBox(
                  height: 5,
                ),
                Text(
                  storeModel.nameAr!,
                  style: TextStyle(
                      color: Color.fromARGB(255, 70, 68, 68),
                      fontSize: 20,
                      fontWeight: FontWeight.bold),
                ),
                Text(
                  storeModel.productname!,
                  style: TextStyle(
                      color: Color.fromARGB(255, 5, 149, 245),
                      fontSize: 20,
                      fontWeight: FontWeight.bold),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      storeModel.rate.toString(),
                      style: TextStyle(fontSize: 20),
                    ),
                    Icon(
                      Icons.star,
                      color: Colors.yellow,
                      size: 30,
                    )
                  ],
                )
              ])),
          SizedBox(
            width: 40,
          )
        ],
      ),
    );
  }
}
