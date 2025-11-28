import 'package:flutter/material.dart';

class Rowdata extends StatelessWidget {
  final IconData icon;
  final String name;
  final String body;
  const Rowdata(
      {super.key, required this.icon, required this.name, required this.body});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Icon(icon),
            const SizedBox(
              width: 30,
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name),
                Text(
                  body,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            )
          ],
        ),
      
        const SizedBox(
          height: 15,
        )
      ],
    );
  }
}
