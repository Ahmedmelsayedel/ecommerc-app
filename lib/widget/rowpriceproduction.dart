import 'package:flutter/material.dart';
import 'package:souq_elbalad/class/appcolor.dart';


class Rowpriceproduction extends StatelessWidget {
  final String title;
  final String body;
  const Rowpriceproduction(
      {super.key, required this.title, required this.body});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          "$title :",
          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
        ),
        const SizedBox(
          width: 20,
        ),
        Text(body,
            style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
                color: Appcolor.scondcolor)),
      ],
    );
  }
}
