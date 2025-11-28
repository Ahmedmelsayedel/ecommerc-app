import 'package:flutter/material.dart';
import 'package:souq_elbalad/widget/rowdrawer.dart';



class Listtiledrawer extends StatelessWidget {
  final String title;
  final IconData icon;
  final void Function()? onTap;

  const Listtiledrawer({super.key, required this.title, this.onTap,required this.icon});
  @override
  Widget build(BuildContext context) {
    
    return ListTile(
      
      title: Rowdrawer(
        name: title,
        icon: icon,
      ),
      onTap: onTap,
    );
  }
}
