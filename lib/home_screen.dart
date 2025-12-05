import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(

        children: [
          SizedBox(height: 50,),
          Card(
            child: ListTile(
              onTap: (){
                Get.defaultDialog(
                  title: 'delete card',
                  middleText: 'do you want to delete?',
                  confirm: TextButton(
                    onPressed: (){
                      Get.back();
                    },
                      child: Text('yes')),
                  cancel: TextButton(
                      onPressed: (){
                        Get.back();
                      },
                      child: Text('No')),
                );
              },
              title: Text('GetX Tutorial'),
              subtitle: Text('hi, this is getx tutorial'),
            ),
          ),
          Card(
            child: ListTile(
              title: Text('GetX bottomsheet'),
              subtitle: Text('hi, this is getx tutorial'),
              onTap: (){
                Get.bottomSheet(
                Container(
                  decoration: BoxDecoration(
                    color: Colors.blueAccent,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Column(
                    children: [
                      ListTile(
                        leading: Icon(Icons.light_mode),
                        title: Text('light theme'),
                        onTap: (){
                          Get.changeTheme(ThemeData.light());
                        },
                      ),
                      ListTile(
                        leading: Icon(Icons.dark_mode),
                        title: Text('dark theme'),
                        onTap: (){
                          Get.changeTheme(ThemeData.dark());
                        },
                      ),
                    ],
                  ),
                )
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(onPressed: (){
        Get.snackbar(
            'hi ismail', 'this is demo',
          colorText: Colors.black,
          backgroundColor: Colors.green,
          snackPosition: SnackPosition.BOTTOM
        );
      },child: Icon(Icons.add),),
    );
  }
}
