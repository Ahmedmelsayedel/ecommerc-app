import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_builder/responsive_builder.dart';
import 'package:souq_elbalad/class/linkip.dart';
import 'package:souq_elbalad/controller/user/userproductionviewcontroller.dart';
import 'package:souq_elbalad/funcation/ratingdialoug.dart';

class Stackproduction extends GetView<Userproductionviewcontroller> {
  const Stackproduction({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        SizedBox(
          height: getValueForScreenType<double>(
            context: context,
            mobile: 450,
            tablet: 350,
            desktop: 350,
          ),
          width: double.infinity,
          child: Container(
            decoration: BoxDecoration(
                color: Color.fromARGB(255, 219, 221, 219),
                borderRadius: BorderRadius.circular(20)),
          ),
        ),
        Positioned(
            right: 50,
            left: 50,
            top: -60,
            child: Column(
              children: [
                CircleAvatar(
                    radius: getValueForScreenType<double>(
                      context: context,
                      mobile: 60,
                      tablet: 80,
                      desktop: 100,
                    ),
                    backgroundColor: Colors.black,
                    child: ClipRRect(
                      borderRadius:
                          BorderRadius.circular(getValueForScreenType<double>(
                        context: context,
                        mobile: 60,
                        tablet: 80,
                        desktop: 100,
                      )),
                      child: controller.storeModel!.image != null
                          ? CachedNetworkImage(
                              imageUrl:
                                  "${Linkip.storelogo}/${controller.storeModel!.image}",
                              height: getValueForScreenType<double>(
                                context: context,
                                mobile: 120,
                                tablet: 160,
                                desktop: 200,
                              ),
                              width: getValueForScreenType<double>(
                                context: context,
                                mobile: 120,
                                tablet: 160,
                                desktop: 200,
                              ),
                              fit: BoxFit.cover,
                            )
                          : Image.asset("image/icon/profile.png"),
                    )),
                SizedBox(
                  height: 15,
                ),
                Text(
                  "${controller.storeModel!.nameAr}",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                if (controller.storeModel!.delivery == 1)
                  Text(
                    "${controller.deliverytype(controller.storeModel!.delivery!)}",
                    style: TextStyle(
                        color: Colors.green,
                        fontSize: getValueForScreenType<double>(
                          context: context,
                          mobile: 15,
                          tablet: 20,
                          desktop: 20,
                        )),
                  ),
                SizedBox(
                  height: getValueForScreenType<double>(
                    context: context,
                    mobile: 0,
                    tablet: 10,
                    desktop: 10,
                  ),
                ),
                MaterialButton(
                  onPressed: () {
                    controller.checkauthtofollow();
                  },
                  child: Text(
                    controller.isfollow == null
                        ? "165".tr
                        : controller.isfollow == false
                            ? "166".tr
                            : "167".tr,
                    style: const TextStyle(color: Colors.white),
                  ),
                  color: Colors.blue,
                ),
              ],
            )),
        Positioned(
          right: getValueForScreenType<double>(
            context: context,
            mobile: 25,
            tablet: 50,
            desktop: 50,
          ),
          top: getValueForScreenType<double>(
            context: context,
            mobile: 190,
            tablet: 50,
            desktop: 50,
          ),
          child: Row(
            children: [
              Icon(
                Icons.person,
                color: Color.fromARGB(255, 99, 99, 99),
              ),
              SizedBox(
                width: 10,
              ),
              Text(
                "${controller.storeModel!.personName}",
                style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: getValueForScreenType<double>(
                      context: context,
                      mobile: 15,
                      tablet: 15,
                      desktop: 15,
                    ),
                    color: Colors.blue),
              ),
            ],
          ),
        ),
        Positioned(
          right: getValueForScreenType<double>(
            context: context,
            mobile: 25,
            tablet: 70,
            desktop: 80,
          ),
          top: getValueForScreenType<double>(
            context: context,
            mobile: 250,
            tablet: 100,
            desktop: 100,
          ),
          child: Row(
            children: [
              Icon(Icons.category),
              SizedBox(
                width: 10,
              ),
              Text(
                "${controller.storeModel!.productname}",
                style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: getValueForScreenType<double>(
                      context: context,
                      mobile: 15,
                      tablet: 15,
                      desktop: 15,
                    ),
                    color: Colors.red),
              ),
            ],
          ),
        ),
        Positioned(
            right: getValueForScreenType<double>(
              context: context,
              mobile: 25,
              tablet: 50,
              desktop: 50,
            ),
            bottom: getValueForScreenType<double>(
              context: context,
              mobile: 100,
              tablet: 20,
              desktop: 20,
            ),
            child: Row(
              children: [
                Icon(
                  Icons.phone,
                  color: Colors.green,
                  size: getValueForScreenType<double>(
                    context: context,
                    mobile: 30,
                    tablet: 40,
                    desktop: 40,
                  ),
                ),
                Text(
                  "0${controller.storeModel!.phoneNumber}",
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: getValueForScreenType<double>(
                        context: context,
                        mobile: 15,
                        tablet: 20,
                        desktop: 20,
                      ),
                      color: Colors.blue),
                ),
              ],
            )),
        Positioned(
            top: getValueForScreenType<double>(
              context: context,
              mobile: 200,
              tablet: 50,
              desktop: 50,
            ),
            left: getValueForScreenType<double>(
              context: context,
              mobile: 25,
              tablet: 50,
              desktop: 50,
            ),
            child: Row(
              children: [
                controller.storeModel!.rate != 0
                    ? Row(
                        children: [
                          Text("${controller.storeModel!.rate}"),
                          const Icon(
                            Icons.star,
                            color: Color.fromARGB(255, 180, 163, 3),
                          ),
                        ],
                      )
                    : const Text("لايوجد تقييمات للمتجر"),
                SizedBox(
                  width: 10,
                ),
                MaterialButton(
                  onPressed: () {
                    showdialog(context);
                  },
                  child: Text(
                    "110".tr,
                    style: const TextStyle(color: Colors.black),
                  ),
                  color: Colors.yellow,
                ),
              ],
            )),
        Positioned(
            left: getValueForScreenType<double>(
              context: context,
              mobile: 25,
              tablet: 50,
              desktop: 50,
            ),
            top: getValueForScreenType<double>(
              context: context,
              mobile: 270,
              tablet: 100,
              desktop: 100,
            ),
            child: Row(
              children: [
                Text(
                  "عدد المشاهدات ",
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                      color: Colors.grey),
                ),
                SizedBox(
                  width: 10,
                ),
                Text(
                  "${controller.storeModel!.views}",
                  style: TextStyle(color: Colors.grey),
                ),
                Icon(
                  Icons.remove_red_eye_rounded,
                  color: Colors.grey,
                )
              ],
            )),
        Positioned(
            left: getValueForScreenType<double>(
              context: context,
              mobile: 25,
              tablet: 50,
              desktop: 50,
            ),
            bottom: getValueForScreenType<double>(
              context: context,
              mobile: 70,
              tablet: 20,
              desktop: 20,
            ),
            child: Row(
              children: [
                Icon(
                  Icons.location_on_outlined,
                  color: Colors.red,
                ),
                SizedBox(
                  width: 10,
                ),
                Text(
                  "${controller.storeModel!.provinceName!}_${controller.storeModel!.cityName}_${controller.storeModel!.street}",
                  style: TextStyle(color: Colors.blue),
                ),
              ],
            )),
      ],
    );
  }
}
