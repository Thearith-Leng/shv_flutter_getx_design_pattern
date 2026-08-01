import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shv_flutter_getx_design_pattern/app/moduls/home/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx((){
      return Scaffold(
        appBar: AppBar(
          iconTheme: IconThemeData(color: Colors.white),
          backgroundColor: Colors.red,
          title: Text(
            "Home Screen",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700),
          ),
          actions: [IconButton(onPressed: () {
            controller.onLogout();
          }, icon: Icon(Icons.logout))],
        ),
        body: controller.loading.value == false
            ? Text("")
            : Center(child: CircularProgressIndicator(color: Colors.red)),
      );
    });
  }
}
