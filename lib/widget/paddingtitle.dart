import 'package:flutter/material.dart';
import 'package:souq_elbalad/class/appcolor.dart';

class Paddingtitle extends StatelessWidget {
  final String title;
  const Paddingtitle({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    
    return  Padding(
      padding: const EdgeInsets.only(bottom: 20, top: 15),
      child: Text(title
        ,
        style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Appcolor.appcolor),
      ),
    );
  }
}
