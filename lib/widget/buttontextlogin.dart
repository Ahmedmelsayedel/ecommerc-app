import 'package:flutter/material.dart';
import 'package:responsive_builder/responsive_builder.dart';

class Buttontextlogin extends StatelessWidget {
  final String text;
  final void Function()? onpressed;
  final String title;
  const Buttontextlogin(
      {super.key, required this.text, this.onpressed, required this.title});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(flex: 2, child: Text(text)),
        Expanded(
            flex: 1,
            child: TextButton(
                onPressed: onpressed,
                child: Text(
                  title,
                  style: TextStyle(
                      fontSize: getValueForScreenType<double>(
                        context: context,
                        mobile: 10,
                        tablet: 10,
                        desktop: 15,
                      ),
                      color: Colors.white),
                )))
      ],
    );
  }
}
