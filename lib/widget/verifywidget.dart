import 'package:flutter/material.dart';

class Verifywidget extends StatelessWidget {
  final String? Function(String?)? validator;
 
  final TextEditingController? controller;
  const Verifywidget({super.key, this.controller,  this.validator});

  @override
  Widget build(BuildContext context) {
    return Container(
        padding: const EdgeInsets.only(top: 100, right: 10, left: 10),
        child: TextFormField(
          validator: validator,
       
          keyboardType: TextInputType.number,
          controller: controller,
          decoration: const InputDecoration(border: OutlineInputBorder()),
        ));
  }
}
