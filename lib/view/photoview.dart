import 'package:flutter/material.dart';
import 'package:photo_view/photo_view.dart';



class Photoview extends StatelessWidget {
  final String  linkip;
  const Photoview({super.key, required this.linkip});

  @override
  Widget build(BuildContext context) {
    
    return PhotoView(
      imageProvider: NetworkImage(linkip),
    );
  }
}
