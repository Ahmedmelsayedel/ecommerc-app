import 'package:custom_refresh_indicator/custom_refresh_indicator.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:souq_elbalad/class/handlingdataview.dart';
import 'package:souq_elbalad/controller/user/storfollowcontroller.dart';
import 'package:souq_elbalad/widget/cardstorefollow.dart';


class Storefollow extends StatelessWidget {
  const Storefollow({super.key});
  @override
  Widget build(BuildContext context) {
    Get.put(Storfollowcontroller());
    return GetBuilder<Storfollowcontroller>(
        builder: (controller) => Handlingdataview(
            statesrequest: controller.statesrequest,
            widget: Scaffold(
                appBar: AppBar(
                  title: Text("168".tr),
                ),
                body: CustomMaterialIndicator(
                  onRefresh: () {
                    return controller.getstore();
                  }, // Your refresh logic
                  backgroundColor: Colors.white,
                  indicatorBuilder: (context, controller) {
                    return const Padding(
                      padding: EdgeInsets.all(6.0),
                      child: CircularProgressIndicator(
                        color: Colors.redAccent,
                      ),
                    );
                  },
                  child: Container(
                    color: Colors.white,
                    padding: const EdgeInsets.all(15),
                    child: ListView.builder(
                      itemCount: controller.store.length,
                      itemBuilder: (context, index) {
                        return Cardstorefollow(
                            storeModel: controller.store[index]);
                      },
                    ),
                  ),
                ))));
  }
}
