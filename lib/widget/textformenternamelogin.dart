import 'package:flutter/material.dart';
import 'package:souq_elbalad/class/appcolor.dart';

class Textformenternamelogin extends StatelessWidget {
  final String hint;
  final IconData? iconData;
  final bool? obscureText;
  final bool? isnumber;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final void Function()? onPressedicon;
  const Textformenternamelogin(
      {super.key,
      required this.hint,
      this.iconData,
      this.onPressedicon,
      this.controller,
      this.validator,
      this.obscureText,
      this.isnumber});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(bottom: 20),
      child: TextFormField(
        keyboardType:
            isnumber != null && isnumber! ? TextInputType.number : null,
        obscureText: obscureText != null && obscureText! ? true : false,
        validator: validator,
        controller: controller,
        decoration: InputDecoration(
          filled: true,
          fillColor: const Color.fromARGB(255, 255, 255, 255),
          contentPadding:
              const EdgeInsets.only(left: 8, bottom: 0, top: 0, right: 15),
          hintText: hint,
          hintStyle: const TextStyle(fontSize: 18, color: Colors.grey),
          focusedBorder: OutlineInputBorder(
              borderSide: const BorderSide(color: Appcolor.scondcolor),
              borderRadius: BorderRadius.circular(25)),
          enabledBorder: OutlineInputBorder(
              borderSide: const BorderSide(color: Colors.grey),
              borderRadius: BorderRadius.circular(25)),
          errorBorder: OutlineInputBorder(
              borderSide: const BorderSide(color: Colors.red),
              borderRadius: BorderRadius.circular(25)),
          suffixIcon:
              IconButton(onPressed: onPressedicon, icon: Icon(iconData)),
          border: const OutlineInputBorder(
            borderSide: BorderSide(
              width: 1,
              style: BorderStyle.none,
            ),
            borderRadius: BorderRadius.all(
              Radius.circular(50),
            ),
          ),
        ),
      ),
    );
  }
}
