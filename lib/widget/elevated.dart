import 'package:flutter/material.dart';
import 'package:souq_elbalad/class/appcolor.dart';


class Elevated extends StatelessWidget {
  final String text;
  final void Function()? onPressed;
  const Elevated({super.key, required this.text, this.onPressed});
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
        style: ElevatedButton.styleFrom(
          foregroundColor: Colors.white,
          backgroundColor: Appcolor.scondcolor,
          elevation: 8,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          side: const BorderSide(color: Appcolor.scondcolor),
        ),
        onPressed: onPressed,
        child: Text(text));
  }
}
