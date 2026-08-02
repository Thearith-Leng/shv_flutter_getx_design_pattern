import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shv_flutter_getx_design_pattern/app/moduls/home/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx((){
      return Scaffold(
        backgroundColor: Colors.white,
        drawer: Drawer(
          backgroundColor: Colors.red,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                height: 150,
              ),
              Column(
                children: [
                  ListTile(
                    onTap: (){
                      Navigator.pop(context);
                      Get.toNamed("/posts");
                    },
                    leading: Icon(Icons.post_add, color: Colors.white, size: 32,),
                    title: Text("List Post",  style: TextStyle(color: Colors.white,fontSize: 18),),
                    trailing: Icon(Icons.navigate_next, color: Colors.white, size: 20,),
                  )
                ],
              )
            ],
          ),
        ),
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
