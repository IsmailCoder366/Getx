import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:getx/navigation/screen3.dart';

class Screen2 extends StatefulWidget {
  var name;
   Screen2({super.key,this.name});

  @override
  State<Screen2> createState() => _Screen2State();
}

class _Screen2State extends State<Screen2> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(Get.arguments[0]),
      ),
      body: Center(
        child: InkWell(
            onTap: (){
              Get.to(Screen3());
            },
            child: Text('screen 2')),
      ),
    );
  }
}
