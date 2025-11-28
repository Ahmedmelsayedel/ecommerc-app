import 'package:flutter/material.dart';
import 'package:souq_elbalad/class/appcolor.dart';


class Cardstore extends StatelessWidget {
  final String title;
  final String? storemodel;
  const Cardstore({super.key, required this.title, this.storemodel});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              "$storemodel",
              style: const TextStyle(fontSize: 20, color: Appcolor.scondcolor),
            )
          ],
        ),
        const Divider()
      ],
    );
  }
}
