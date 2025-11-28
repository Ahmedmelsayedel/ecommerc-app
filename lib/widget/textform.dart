import 'package:flutter/material.dart';

class Textform extends StatelessWidget {
  final String hint;
  final IconData? iconData;
  final bool? obscureText;
  final bool? isnumber;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final void Function()? onPressedicon;
  const Textform(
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
        keyboardType: isnumber == true ? TextInputType.number : null,
        obscureText: obscureText == false || obscureText == null ? false : true,
        validator: validator,
        controller: controller,
        decoration: InputDecoration(
            suffixIcon: IconButton(
              onPressed: onPressedicon,
              icon: Icon(iconData),
            ),
            labelText: hint,
            border: const OutlineInputBorder()),
      ),
    );
  }
}
