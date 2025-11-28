import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_builder/responsive_builder.dart';
import 'package:souq_elbalad/class/appcolor.dart';
import 'package:souq_elbalad/class/onbordingmodel.dart';
import 'package:souq_elbalad/controller/mainpagefolder/onbordingcontroller.dart';


class Pageviewinscreen extends GetView<Onbordingcontroller> {
  const Pageviewinscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PageView.builder(
        controller: controller.pageController,
        onPageChanged: (value) {
          controller.pagenext(value);
        },
        itemCount: onbordingmodel.length,
        itemBuilder: (context, index) {
          return Column(children: [
            const SizedBox(
              height: 20,
            ),
            Image.asset(
              onbordingmodel[index].image,
              width: getValueForScreenType<double>(
                context: context,
                mobile: 300,
                tablet: 400,
                desktop: 60,
              ),
              height: getValueForScreenType<double>(
                context: context,
                mobile: 400,
                tablet: 550,
                desktop: 60,
              ),
              fit: BoxFit.fill,
            ),
            const SizedBox(
              height: 30,
            ),
            Container(
              alignment: Alignment.center,
              child: Text(
                onbordingmodel[index].body,
                textAlign: TextAlign.center,
                style: TextStyle(
                    fontSize: getValueForScreenType<double>(
                      context: context,
                      mobile: 15,
                      tablet: 20,
                      desktop: 60,
                    ),
                    color: Appcolor.appcolor,
                    fontWeight: FontWeight.bold),
              ),
            )
          ]);
        });
  }
}
