import 'package:flutter/material.dart';
import 'package:souq_elbalad/funcation/statesrequest.dart';


class Handlingdataview extends StatelessWidget {
  final Statesrequest statesrequest;
  
  final Widget widget;

  const Handlingdataview(
      {super.key, required this.statesrequest, required this.widget});

  @override
  Widget build(BuildContext context) {
    return statesrequest == Statesrequest.failur
        ? Container(
            color: Colors.white,
            child: const Center(
              child: Text(
                "Check internet",
                style: TextStyle(fontSize: 15, color: Colors.red),
              ),
            ))
        : statesrequest == Statesrequest.serverfailur
            ? const Center(
                child: Text("check internet"),
              )
            : statesrequest == Statesrequest.loading 
                ? Container(
                    color: Colors.white,
                    child: const Center(
                      child: CircularProgressIndicator(),
                    ))
                : statesrequest == Statesrequest.serveroffline
                    ? const Center(
                        child: Text("serveroffline"),
                      )
                    : widget;
  }
}
