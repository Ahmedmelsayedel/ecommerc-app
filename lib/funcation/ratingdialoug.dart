import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rating_dialog/rating_dialog.dart';
import 'package:souq_elbalad/class/appcolor.dart';

import 'package:souq_elbalad/controller/user/userproductionviewcontroller.dart';

void showdialog(BuildContext context) {
  Userproductionviewcontroller controller =
      Get.put(Userproductionviewcontroller());
  showDialog(
      context: context,
      barrierDismissible: true, // set to false if you want to force a rating
      builder: (context) => RatingDialog(
          enableComment: false,
          initialRating: 1.0,
          // your app's name?
          title: const Text(
            'Expansion',
            textAlign: TextAlign.center,
            style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: Appcolor.appcolor),
          ),
          // encourage your user to leave a high rating?
          message: Text(
            '111'.tr,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 15),
          ),

          // your app's logo?
          //  image: Image.asset(Imageasset.imagethree,height: 15,),
          submitButtonText: '145'.tr,
          commentHint: 'Set your custom comment hint',
          onSubmitted: (response) {
            controller.checkauthtorate(response.rating.toInt());
            
          }));
}
