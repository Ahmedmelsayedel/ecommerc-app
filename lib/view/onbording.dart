import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:souq_elbalad/controller/mainpagefolder/onbordingcontroller.dart';
import 'package:souq_elbalad/widget/buttomonbording.dart';
import 'package:souq_elbalad/widget/onbordingscreen.dart';
import 'package:souq_elbalad/widget/underpageonbording.dart';


class Onbording extends StatelessWidget {
  const Onbording({super.key});

  @override
  Widget build(BuildContext context) {
     Get.put(Onbordingcontroller());
    return const Scaffold(
        body: Column(
      children: [
        Expanded(flex: 2, child: Pageviewinscreen()),
        Expanded(
            flex: 1,
            child: Column(
              children: [Buttoninbording(), Underpageonbording()],
            ))
      ],
    ));
  }
}
