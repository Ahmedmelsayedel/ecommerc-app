import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_builder/responsive_builder.dart';
import 'package:souq_elbalad/class/appcolor.dart';
import 'package:souq_elbalad/class/linkip.dart';
import 'package:souq_elbalad/controller/mainpagefolder/firstpagecontroller.dart';


import 'package:souq_elbalad/model/storemodel.dart';

class Cardstoresearch extends StatelessWidget {
  final StoreModel storeModel;

  const Cardstoresearch({
    super.key,
    required this.storeModel,
  });
  @override
  Widget build(BuildContext context) {
    Firstpagecontroller controller = Get.put(Firstpagecontroller());
    return InkWell(
      onTap: () {
    //  controller.viewproducations(storeModel.id!, storeModel);
        controller.goToproductionview(storeModel);
      },
      child: Column(
        children: [
          Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Expanded(
              flex: 2,
              child: CircleAvatar(
                  radius: getValueForScreenType<double>(
                    context: context,
                    mobile: 40,
                    tablet: 50,
                    desktop: 100,
                  ),
                  backgroundColor: Colors.black,
                  child: ClipRRect(
                    borderRadius:
                        BorderRadius.circular(getValueForScreenType<double>(
                      context: context,
                      mobile: 40,
                      tablet: 50,
                      desktop: 100,
                    )),
                    child: storeModel.image != null
                        ? CachedNetworkImage(
                            imageUrl: "${Linkip.storelogo}/${storeModel.image}",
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
            ),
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
                  child: Row(
                    children: [
                      Text(
                        "169".tr,
                        style: const TextStyle(
                            color: Color.fromARGB(255, 236, 110, 6)),
                      ),
                      const SizedBox(
                        width: 5,
                      ),
                      Text(
                        storeModel.followers.toString(),
                        style: const TextStyle(
                            color: Color.fromARGB(255, 236, 110, 6)),
                      ),
                    ],
                  ),
                ),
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
      ),
    );
  }
}
