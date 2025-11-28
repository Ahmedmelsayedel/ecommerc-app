
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:souq_elbalad/controller/mainpagefolder/onbordingcontroller.dart';


class Buttoninbording extends GetView<Onbordingcontroller> {
  const Buttoninbording({super.key});

  @override
  Widget build(BuildContext context) {

    return MaterialButton(
        onPressed: () {
          controller.next();
        },
        color: Colors.blue,
        textColor: Colors.white,
        height: 50,
        minWidth: 200,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(22.0),
        ),
        child: Text("164".tr));
  }
}