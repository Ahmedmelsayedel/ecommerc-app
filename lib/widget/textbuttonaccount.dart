import 'package:flutter/material.dart';

class Textbuttonaccount extends StatelessWidget {
  final String title;
  final void Function()? onPressed;
  final Color color;
  const Textbuttonaccount({super.key, required this.title, this.onPressed,required this.color,});

  @override
  Widget build(BuildContext context) {
    return TextButton(
        onPressed: onPressed,
        child: Text(
          title,
          style: TextStyle(color:color ),
        ));
  }
}
