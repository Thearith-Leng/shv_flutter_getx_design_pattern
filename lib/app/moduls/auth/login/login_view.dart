import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:shv_flutter_getx_design_pattern/app/moduls/auth/login/login_controller.dart';
import 'package:shv_flutter_getx_design_pattern/app/widgets/custom_button_widget.dart';
import 'package:shv_flutter_getx_design_pattern/app/widgets/custom_input_widget.dart';

class LoginView extends GetView<LoginController> {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          title: Text(
            "Login",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700),
          ),
          iconTheme: IconThemeData(color: Colors.white),
          backgroundColor: Colors.red,
        ),
        body: Container(
          padding: EdgeInsetsGeometry.symmetric(horizontal: 16, vertical: 35),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CustomInputWidget(
                controller: controller.usernameController.value,
                hinText: "Enter Your Username",
                label: "Username",
              ),
              CustomInputWidget(
                controller: controller.passwordController.value,
                hinText: "Enter Your Password",
                label: "Password",
                obscureText: controller.isPasswordHidden.value,
                suffixIcon: IconButton(
                  icon: Icon(
                    controller.isPasswordHidden.value
                        ? Icons.visibility_off
                        : Icons.visibility,
                  ),
                  onPressed: controller.togglePasswordVisibility,
                ),
              ),
              CustomButtonWidget(
                loading: controller.loading.value,
                label: "Login",
                onClick: () {
                  controller.onLogin();
                },
              ),
              SizedBox(height: 20),
              TextButton(
                onPressed: () => Get.toNamed("/register"),
                child: const Text("Do you have an account? Register"),
              ),
            ],
          ),
        ),
      );
    });
  }
}
