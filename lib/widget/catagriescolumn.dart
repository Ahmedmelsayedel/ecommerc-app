import 'package:flutter/material.dart';
import 'package:responsive_builder/responsive_builder.dart';

class Catagriescolumn extends StatelessWidget {
  final String image;
  final String title;
  final Function()? onTap;
  const Catagriescolumn(
      {super.key, required this.image, required this.title, this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            children: [
              Container(
                  height: getValueForScreenType<double>(
                    context: context,
                    mobile: 50,
                    tablet: 70,
                    desktop: 80,
                  ),
                  width: getValueForScreenType<double>(
                    context: context,
                    mobile: 50,
                    tablet: 70,
                    desktop: 80,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(70),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(50),

                    child: Image.asset(
                      
                      image,
                      height: 15,
                    ),
                  )),
              SizedBox(
                width: getValueForScreenType<double>(
                  context: context,
                  mobile: 50,
                  tablet: 100,
                  desktop: 120,
                ),
              )
            ],
          ),
          Padding(
            padding: EdgeInsets.only(
                left: getValueForScreenType<double>(
              context: context,
              mobile: 50,
              tablet: 100,
              desktop: 120,
            )),
            child: Text(
              title,
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
            ),
          )
        ],
      ),
    );
  }
}
