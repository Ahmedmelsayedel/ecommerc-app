import 'package:flutter/material.dart';



class Rowpricebeforediscount extends StatelessWidget {
  final String title;
  final String body;
  const Rowpricebeforediscount(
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
              decoration: TextDecoration.lineThrough,
                fontSize: 15,
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255, 63, 68, 73))),
      ],
    );
  }
}
