import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class Responsive extends StatefulWidget {
  const Responsive({super.key});

  @override
  State<Responsive> createState() => _ResponsiveState();
}

class _ResponsiveState extends State<Responsive> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
      // height: MediaQuery.of(context).size.height * .2,
        height: Get.height * 0.1,
        // width: Get.width * .5,
        color: Colors.red,
        child: Center(child: Text('container1')),
      ),
    );
  }
}
