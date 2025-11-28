import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:responsive_builder/responsive_builder.dart';
import 'package:souq_elbalad/class/appcolor.dart';

import 'package:souq_elbalad/class/handlingdataview.dart';
import 'package:souq_elbalad/controller/login/logincontorller.dart';
import 'package:souq_elbalad/funcation/validate.dart';

import 'package:souq_elbalad/widget/buttontextlogin.dart';

import 'package:souq_elbalad/widget/elevatedlogin.dart';
import 'package:souq_elbalad/widget/textbuttonaccount.dart';

import 'package:souq_elbalad/widget/textformenternamelogin.dart';
import 'package:souq_elbalad/widget/titleapp.dart';

class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(Logincontorller());
    return GetBuilder<Logincontorller>(
      builder: (controller) => Handlingdataview(
        statesrequest: controller.statesrequest,
        widget: Form(
          key: controller.fomstate,
          child: Scaffold(
              body: Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                  image: AssetImage('image/icon/background.jpg'),
                  fit: BoxFit.cover),
            ),
            child: Center(
              child: Container(
                decoration: BoxDecoration(boxShadow: [
                  BoxShadow(
                      color: Colors.black.withOpacity(0.1), // لون الظل
                      spreadRadius: 5, // انتشار الظل
                      blurRadius: 5, // مدى النعومة
                      offset: Offset(0, 4)),
                ], border: Border.all(color: Colors.grey)),
                height: getValueForScreenType<double>(
                  context: context,
                  mobile: 400,
                  tablet: 500,
                  desktop: 500,
                ),
                width: getValueForScreenType<double>(
                  context: context,
                  mobile: double.infinity,
                  tablet: 800,
                  desktop: 800,
                ),
                child: Row(
                  children: [
                    Expanded(
                      flex: getValueForScreenType<int>(
                        context: context,
                        mobile: 3,
                        tablet: 2,
                        desktop: 2,
                      ),
                      child: Container(
                        padding: EdgeInsets.only(
                          right: getValueForScreenType<double>(
                            context: context,
                            mobile: 10,
                            tablet: 50,
                            desktop: 50,
                          ),
                          left: getValueForScreenType<double>(
                            context: context,
                            mobile: 10,
                            tablet: 50,
                            desktop: 50,
                          ),
                        ),
                        color: Appcolor.mixedColor,
                        height: double.infinity,
                        width: 300,
                        child: ListView(
                          children: [
                            SizedBox(
                              height: getValueForScreenType<double>(
                                context: context,
                                mobile: 0,
                                tablet: 100,
                                desktop: 100,
                              ),
                            ),

                            //  Center( child: Image.asset("image/icon/icon.png",
                            //  ),
                            Center(child: Titleapp()),
                            //    Bodylogin(
                            //     text: "57".tr,
                            //   ),
                            //   Container(
                            //      padding: const EdgeInsets.only(bottom: 50),
                            //      child: Text(
                            //       "58".tr,
                            //       style: const TextStyle(fontSize: 15),
                            //     )),
                            Textformenternamelogin(
                              controller: controller.email,
                              validator: (val) {
                                return valdator(val!, 5, 50, "email");
                              },
                              hint: "59".tr,
                            ),
                            Textformenternamelogin(
                              controller: controller.password,
                              validator: (val) {
                                return valdator(val!, 6, 20, "password");
                              },
                              obscureText: controller.ishide,
                              hint: "60".tr,
                              iconData: controller.ishide == true
                                  ? Icons.visibility_off
                                  : Icons.remove_red_eye,
                              onPressedicon: () {
                                controller.changehidepass();
                              },
                            ),
                            Row(
                              children: [
                                Textbuttonaccount(
                                  title: "62".tr,
                                  onPressed: () {
                                    controller.goToCheckEmail();
                                  },
                                  color: Colors.white,
                                ),
                              ],
                            ),

                            Elevatedlogin(
                              text: "61".tr,
                              onPressed: () {
                                controller.login();
                              },
                            ),

                            ///     ElevatedButton(
                            //      onPressed: () {
                            //      //  controller.signwithgoogle();
                            //  },
                            //child: Row(
                            //mainAxisAlignment: MainAxisAlignment.center,
                            //            children: [
                            //            Text("147".tr),
                            //          Image.asset(
                            //          "image/icon/search.png",
                            //        height: getValueForScreenType<double>(
                            //        context: context,
                            //      mobile: 10,
                            //                tablet: 10,
                            //              desktop: 20,
                            //          ),
                            //        width: getValueForScreenType<double>(
                            //        context: context,
                            //      mobile: 10,
                            //    tablet: 10,
                            //  desktop:20 ,
                            //                  ),
                            //              )
                            //          ],
                            //      )),
                            Buttontextlogin(
                              text: "63".tr,
                              title: "64".tr,
                              onpressed: () {
                                controller.goToSignup();
                              },
                            )
                          ],
                        ),
                      ),
                    ),
                    Expanded(
                        flex: getValueForScreenType<int>(
                          context: context,
                          mobile: 2,
                          tablet: 2,
                          desktop: 2,
                        ),
                        child: Container(
                            height: double.infinity,
                            width: 300,
                            color: Colors.white,
                            child: Image.asset("image/icon/onbor.png"))),
                  ],
                ),
              ),
            ),
          )),
        ),
      ),
    );
  }
}
