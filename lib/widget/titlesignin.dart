import 'package:flutter/material.dart';
import 'package:get/get.dart';




class Titlesignin extends StatelessWidget {
  const Titlesignin({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(padding: const EdgeInsets.only(bottom: 30),
  child:    Text(
      "Expansion".tr,
      style: const TextStyle(
          fontSize: 30, fontWeight: FontWeight.bold, color: Colors.white),
    ));
  }
}
