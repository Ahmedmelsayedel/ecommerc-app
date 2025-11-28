import 'package:flutter/material.dart';
import 'package:souq_elbalad/class/appcolor.dart';


class Custommatrial extends StatelessWidget {
  final void Function()? onPressed;
  final String text;
  final IconData iconData;
  final bool? active;
  const Custommatrial({
    super.key,
    required this.onPressed,
    required this.text,
    required this.iconData,
    this.active,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      minWidth: 2,
      onPressed: onPressed,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            iconData,
            color: active == true
                ? const Color.fromARGB(255, 44, 151, 252)
                : Appcolor.appcolor,
          ),
          Text(
            (text),
            style: TextStyle(
              fontSize: 12,
              color: active == true
                  ? const Color.fromARGB(255, 44, 151, 252)
                  : Appcolor.appcolor,
            ),
          )
        ],
      ),
    );
  }
}
