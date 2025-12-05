import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:getx/state_management/counter.dart';
class Counterexample extends StatefulWidget {
  const Counterexample({super.key});

  @override
  State<Counterexample> createState() => _CounterexampleState();
}

class _CounterexampleState extends State<Counterexample> {

  CounterController controller = Get.put(CounterController());

  @override
  Widget build(BuildContext context) {
    print('build');
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Center(child: Obx((){
            return Text(controller.counter.toString());
    }),)
        ],
      ),
      floatingActionButton: FloatingActionButton(onPressed: (){
        controller.incrementCounter();
      }),
    );
  }
}
