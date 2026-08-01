import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:shv_flutter_getx_design_pattern/app/data/access_token.dart';

class LoginController extends GetxController {
  var usernameController = TextEditingController().obs;
  var passwordController = TextEditingController().obs;
  var loading = false.obs;

  Future<void> onLogin() async {
    var username = usernameController.value.text;
    var password = passwordController.value.text;
    if(username.isEmpty){
      Get.snackbar("Error", "Username is required");
      return;
    }
    if(password.isEmpty){
      Get.snackbar("Error", "Password is required");
      return;
    }
    loading.value = true;
    await Future.delayed(Duration(seconds: 3));
    loading.value = false;
    AccessToken.saveToken(
      username: username,
      token: "TOKEN",
      refresh: "REFRESH"
    );
    Get.offNamed("/home");
  }
}