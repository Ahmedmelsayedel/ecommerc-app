import 'package:flutter/material.dart';
import 'package:get/get.dart';




class Titleapp extends StatelessWidget {
  const Titleapp({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(padding: const EdgeInsets.only(bottom: 30),
  child:    Text(
      "Welcome".tr,
      style: const TextStyle(
          fontSize: 30, fontWeight: FontWeight.bold, color: Colors.white),
    ));
  }
}
