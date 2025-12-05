import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../slider.dart';

class SliderExampler extends StatefulWidget {
  const SliderExampler({super.key});

  @override
  State<SliderExampler> createState() => _SliderExamplerState();
}

class _SliderExamplerState extends State<SliderExampler> {

  Sliders slider = Get.put(Sliders());

  @override
  Widget build(BuildContext context) {
    print('build');
    return Scaffold(
      appBar: AppBar(
        title: Text('Slider'),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Obx((){
            return Container(
            height: 200,
            width: 200,
    color: Colors.red.withOpacity(slider.opacity.value),

    );
    }),
         Obx((){
           return  Slider(value: slider.opacity.value, onChanged: (values){
              slider.opacity.value = values;
              slider.setOpacity(values);

           });
         })
        ],
      ),
    );
  }
}
