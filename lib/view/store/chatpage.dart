import 'package:chat_bubbles/bubbles/bubble_special_three.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import 'package:souq_elbalad/class/appcolor.dart';
import 'package:souq_elbalad/class/handlingdataview.dart';
import 'package:souq_elbalad/controller/mainpagefolder/chatpagecontroller.dart';
import 'package:souq_elbalad/widget/textentername.dart';

class Chatpage extends StatelessWidget {
  const Chatpage({super.key});
  @override
  Widget build(BuildContext context) {
    Get.put(Chatpagecontroller());
    return GetBuilder<Chatpagecontroller>(
        builder: (controller) => Handlingdataview(
            statesrequest: controller.statesrequest,
            widget: Scaffold(
              bottomSheet: Row(
                children: [
                  Expanded(
                    flex: 6,
                    child: Textformentername(
                      controller: controller.message,
                      hint: "type message",
                    ),
                  ),
                  Expanded(
                    flex: 1,
                    child: Padding(
                      padding: EdgeInsets.only(bottom: 6),
                      child: MaterialButton(
                        onPressed: () {
                          controller.sendmessage();
                        },
                        child: Icon(
                          Icons.send,
                          color: Colors.white,
                        ),
                        height: 60,
                        shape: const CircleBorder(),
                        color: Appcolor.appcolor,
                      ),
                    ),
                  ),
                ],
              ),
              appBar: AppBar(
                backgroundColor: const Color.fromARGB(255, 128, 123, 123),
                title: Text(
                  "175".tr,
                  style: TextStyle(fontSize: 15),
                ),
              ),
              body: Container(
                color: Colors.white,
                padding: EdgeInsets.all(15),
                child: ListView.builder(
                  itemCount: controller.chatmessage.length,
                  itemBuilder: (context, index) {
                    return BubbleSpecialThree(
                      isSender: controller.chatmessage[index].senderid ==
                              controller.myservcis.sharedPreferences
                                  .getInt("id")
                          ? true
                          : false,
                      text: controller.chatmessage[index].message!,
                      color: Color(0xFF1B97F3),
                      tail: true,
                      textStyle: TextStyle(color: Colors.white, fontSize: 16),
                    );
                  },
                ),
              ),
            )));
  }
}
