import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:souq_elbalad/class/appcolor.dart';


class Bodylogin extends StatelessWidget {
  final String text;
  const Bodylogin({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(bottom: 30),
      child: Text(
      text,
        style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Appcolor.scondcolor),
      ),
    );
  }
}
