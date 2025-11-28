import 'package:flutter/material.dart';
import 'package:souq_elbalad/class/appcolor.dart';

class Appbarhome extends StatelessWidget {
  final void Function()? onPressedsearch;
  final String hinttext;

  final void Function(String)? onChanged;
  final TextEditingController? mycontroller;
  const Appbarhome(
      {super.key,
      this.onPressedsearch,
      required this.hinttext,
      this.onChanged,
      this.mycontroller});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
        height: 40,
        width: 50,
        child: TextFormField(
            cursorColor: Colors.white,
            controller: mycontroller,
            onChanged: onChanged,
            style: const TextStyle(
                fontWeight: FontWeight.normal,
                fontSize: 15,
                color: Colors.white),
            decoration: InputDecoration(
                fillColor: Appcolor.scondcolor,
                filled: true,
                prefixIcon: IconButton(
                  icon: const Icon(
                    Icons.search,
                    color: Colors.white,
                  ),
                  onPressed: onPressedsearch,
                ),
                focusedBorder: OutlineInputBorder(
                    borderSide: const BorderSide(color: Colors.white),
                    borderRadius: BorderRadius.circular(10)),
                labelText: hinttext,
                labelStyle: const TextStyle(fontSize: 18, color: Colors.white),
                enabledBorder: OutlineInputBorder(
                  borderSide: const BorderSide(color: Colors.grey),
                  borderRadius: BorderRadius.circular(10),
                ))));
  }
}
