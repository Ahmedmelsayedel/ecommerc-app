import 'package:flutter/material.dart';
import 'package:souq_elbalad/widget/materialaccount.dart';


class Submitbutton extends StatelessWidget {
  final String text;
  final void Function()? onPressed;
  const Submitbutton({super.key, required this.text, this.onPressed});



  @override
  Widget build(BuildContext context) {
   
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 80),
      child: Materialaccount(
        onPressed: onPressed,
        text: text,
      ),
    );
  }
}
