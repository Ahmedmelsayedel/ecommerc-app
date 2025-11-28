  import 'package:flutter/material.dart';
import 'package:get/get.dart';


  chooseImage() {
    Get.bottomSheet(
        backgroundColor: Colors.white,
        SizedBox(
          height: 150,
          width: double.infinity,
          child: Column(
            children: [
              const Text(
                "Choose Image From",
                style: TextStyle(fontSize: 20),
              ),
              TextButton(
                  onPressed: () {
                   

                  },
                  child: const Text(
                    "Camera",
                    style: TextStyle(fontSize: 15),
                  )),
              TextButton(
                  onPressed: () {
                 
                  },
                  child: const Text(
                    "Gallery",
                    style: TextStyle(fontSize: 15),
                  )),
            ],
          ),
        ));
  }