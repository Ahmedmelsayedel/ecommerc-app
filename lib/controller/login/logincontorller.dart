import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:souq_elbalad/class/pagename.dart';
import 'package:souq_elbalad/data/auth.dart';
import 'package:souq_elbalad/funcation/handlingdata.dart';
import 'package:souq_elbalad/funcation/statesrequest.dart';
import 'package:souq_elbalad/servcis/myservcis.dart';

class Logincontorller extends GetxController {
  Googlelogindata googlelogindata = Googlelogindata(Get.find());
  GlobalKey<FormState> fomstate = GlobalKey<FormState>();
  Myservcis myservcis = Get.find();
  late TextEditingController email;
  late TextEditingController password;
  Statesrequest statesrequest = Statesrequest.none;
  Logindata logindata = Logindata(Get.find());
  bool ishide = true;

  changehidepass() {
    ishide = ishide == false ? true : false;
    update();
  }

  @override
  void onInit() {
    email = TextEditingController();
    password = TextEditingController();

    super.onInit();
    
  }

 

  login() async {
    if (fomstate.currentState!.validate()) {
      statesrequest = Statesrequest.loading;
      update();
      var response = await logindata.getdata(email.text, password.text);
      statesrequest = handlingdata(response);
      if (statesrequest == Statesrequest.success) {
        if (response["status"] == "success") {
          if (response["data"][0]["user_approve"] == 1) {
            if (response["data"][0]["sort"] == 1) {
              myservcis.sharedPreferences
                  .setInt("id", (response["data"][0]["user_id"]));
              myservcis.sharedPreferences
                  .setInt("sort", (response["data"][0]["sort"]));
              myservcis.sharedPreferences
                  .setInt("phone", (response["data"][0]["user_phone"]));
              myservcis.sharedPreferences
                  .setInt("number_pay", (response["data"][0]["number_pay"]));
              myservcis.sharedPreferences
                  .setString("name", response["data"][0]["user_name"]);
              myservcis.sharedPreferences
                  .setString("email", response["data"][0]["user_email"]);
              myservcis.sharedPreferences.setString("2", "store");

              Get.offAllNamed(Pagename.showstore);
            } else {
              myservcis.sharedPreferences
                  .setInt("id", (response["data"][0]["user_id"]));
              myservcis.sharedPreferences
                  .setInt("phone", (response["data"][0]["user_phone"]));
              myservcis.sharedPreferences
                  .setString("name", response["data"][0]["user_name"]);
              myservcis.sharedPreferences
                  .setString("email", response["data"][0]["user_email"]);
              myservcis.sharedPreferences.setString("1", "home");

              Get.offAllNamed(Pagename.firstpage);
            }
          } else {
            Get.toNamed(Pagename.verifycodesignin,
                arguments: {"email": email.text, "go": "go"});
          }
        } else {
          Get.defaultDialog(title: "80".tr, middleText: "81".tr);
        }
      } else {
        statesrequest = Statesrequest.failur;
      }
    }
    update();
  }

  goToSignup() {
    Get.offAllNamed(Pagename.signin);
  }

  goToCheckEmail() {
    Get.toNamed(Pagename.checkemail);
  }

  //Future signInWithGoogle() async {
  //  try {
  // Trigger the authentication flow
  // final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();
  //   if (googleUser == null) {
  //     return;
  // }

  // Obtain the auth details from the request
  //  final GoogleSignInAuthentication? googleAuth =
  //      await googleUser.authentication;

  // Create a new credential
  // final credential = GoogleAuthProvider.credential(
  //  accessToken: googleAuth?.accessToken,
  //  idToken: googleAuth?.idToken,
  // );

  // Once signed in, return the UserCredential
  // await FirebaseAuth.instance.signInWithCredential(credential);
  // getdatalogin(FirebaseAuth.instance.currentUser!.email);
  ///  } catch (e) {
  //  print(
  //      '==================================Error signing in with Google: $e');
  // Handle the error here
  // }
  //}

  // signwithgoogle() async {
  //  await signInWithGoogle();
  //}

  // getdatalogin(String? email) async {
  // statesrequest = Statesrequest.loading;
  // update();
  // var response = await googlelogindata.get(email!);
  // statesrequest = handlingdata(response);
  // if (statesrequest == Statesrequest.success) {
  //   if (response["status"] == "success") {
  //     if (response["data"][0]["sort"] == 1) {
  //       myservcis.sharedPreferences
  //          .setInt("id", (response["data"][0]["user_id"]));
  //      myservcis.sharedPreferences
  //           .setInt("sort", (response["data"][0]["sort"]));
//          myservcis.sharedPreferences
  //          .setInt("phone", (response["data"][0]["user_phone"]));
  //       myservcis.sharedPreferences
  //           .setString("name", response["data"][0]["user_name"]);
  //       myservcis.sharedPreferences
  //           .setString("email", response["data"][0]["user_email"]);
  //       myservcis.sharedPreferences.setString("2", "store");
//
  //  Get.offAllNamed(Pagename.showstore);
  //     } else {
  //    myservcis.sharedPreferences
  //       .setInt("id", (response["data"][0]["user_id"]));
//          myservcis.sharedPreferences
  //       .setInt("phone", (response["data"][0]["user_phone"]));
//          myservcis.sharedPreferences
  //       .setString("name", response["data"][0]["user_name"]);
  //   myservcis.sharedPreferences
  //       .setString("email", response["data"][0]["user_email"]);
  //   myservcis.sharedPreferences.setString("1", "home");

  //    Get.offAllNamed(Pagename.home);
  //  }
//      } else {
  //   Get.toNamed(Pagename.addData);
  //   // Get.defaultDialog(title: "80".tr, middleText: "81".tr);
  //  }
  // } else {
  //   statesrequest = Statesrequest.failur;
  // }
  // update();
}
