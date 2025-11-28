import 'package:flutter/material.dart';
import 'package:souq_elbalad/class/appcolor.dart';


class Elevatedlogin extends StatelessWidget {
  final String text;
  final void Function()? onPressed;
  const Elevatedlogin({super.key, required this.text, this.onPressed});
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
        style: ElevatedButton.styleFrom(
          foregroundColor: Colors.white,
          backgroundColor: Color.fromARGB(255, 68, 179, 54),
          elevation: 8,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          side: const BorderSide(color:Color.fromARGB(255, 68, 179, 54),),
        ),
        onPressed: onPressed,
        child: Text(text));
  }
}
