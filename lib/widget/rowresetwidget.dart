import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:souq_elbalad/class/appcolor.dart';

class RowResetWidget extends StatelessWidget {
  final String title;
  final String body;
  const RowResetWidget({super.key, required this.title, required this.body});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          "$title :",
          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
        ),
        const SizedBox(
          width: 10,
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
