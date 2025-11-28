import 'package:flutter/material.dart';
import 'package:souq_elbalad/class/appcolor.dart';

class Rowdrawer extends StatelessWidget {
  final String name;
  final IconData? icon;
  const Rowdrawer({super.key, required this.name, this.icon});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          icon,
          color: Colors.black,
        ),
        const SizedBox(
          width: 10,
        ),
        Text(
          name,
          style: const TextStyle(
              fontWeight: FontWeight.bold, color: Appcolor.appcolor),
        ),
      ],
    );
  }
}
