import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:souq_elbalad/class/onbordingmodel.dart';
import 'package:souq_elbalad/controller/mainpagefolder/onbordingcontroller.dart';


class Underpageonbording extends StatelessWidget {
  const Underpageonbording({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<Onbordingcontroller>(
        builder: (controller) => Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ...List.generate(
                    onbordingmodel.length,
                    (index) => AnimatedContainer(
                        duration: const Duration(milliseconds: 900),
                          margin: const EdgeInsets.only(top: 30, right: 17),
                          width: controller.curenpage == index ? 20 : 6,
                          height: 6,
                          decoration: BoxDecoration(
                              color: Colors.blue,
                              borderRadius: BorderRadius.circular(10)),
                        ))
              ],
            ));
  }
}
