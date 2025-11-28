import 'package:flutter/material.dart';
import 'package:souq_elbalad/class/appcolor.dart';
import 'package:souq_elbalad/funcation/statesrequest.dart';



class Materialaccount extends StatelessWidget {
 final Statesrequest? statesrequest;
  final String text;
  final void Function()? onPressed;
  const Materialaccount({super.key, required this.text, this.onPressed,  this.statesrequest});

  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      onPressed: onPressed,
      color: Appcolor.scondcolor,
      textColor: Colors.white,
      child:statesrequest==Statesrequest.loading?const CircularProgressIndicator():
       Text(text),
    );
  }
}
