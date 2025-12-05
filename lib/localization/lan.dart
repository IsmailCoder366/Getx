import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Lan extends StatefulWidget {
  const Lan({super.key});

  @override
  State<Lan> createState() => _LanState();
}

class _LanState extends State<Lan> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.red,
        title: Text('message'.tr),)
    );
  }
}
