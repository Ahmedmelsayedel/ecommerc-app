import 'package:flutter/material.dart';
import 'package:souq_elbalad/class/appcolor.dart';

class Titlepage extends StatelessWidget {
  final String title;
  const Titlepage({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
        padding: const EdgeInsets.only(bottom: 15),
        child: Text(
          title,
          style: const TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold,
              color: Appcolor.appcolor),
        ));
  }
}
