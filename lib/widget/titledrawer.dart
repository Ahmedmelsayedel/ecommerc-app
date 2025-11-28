import 'package:flutter/material.dart';
import 'package:souq_elbalad/class/appcolor.dart';


class Titledrawer extends StatelessWidget {
  const Titledrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 150,
      decoration: const BoxDecoration(
          color: Appcolor.scondcolor,
          borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(35),
              bottomRight: Radius.circular(35))),
      child: const Center(
        child: Text(
          "Expansion",
          style: TextStyle(
              fontSize: 30, fontWeight: FontWeight.bold, color: Colors.white),
        ),
      ),
    );
  }
}
