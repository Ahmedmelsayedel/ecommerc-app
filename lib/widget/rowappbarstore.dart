import 'package:flutter/material.dart';
import 'package:responsive_builder/responsive_builder.dart';

class Rowappbarstore extends StatelessWidget {
  final String title;
  final String body;
  const Rowappbarstore({super.key, required this.title, required this.body});
  @override
  Widget build(BuildContext context) {
   
    return Row(
      children: [
        Text(
          title,
          style: TextStyle(
              fontSize: getValueForScreenType<double>(
                context: context,
                mobile: 12,
                tablet: 20,
                desktop: 60,
              ),
              color: Colors.white),
        ),
        const SizedBox(
          width: 20,
        ),
        Text(
          body,
          style: TextStyle(
              fontSize: getValueForScreenType<double>(
                context: context,
                mobile: 12,
                tablet: 20,
                desktop: 60,
              ),
              color: Colors.white),
        )
      ],
    );
  }
}
