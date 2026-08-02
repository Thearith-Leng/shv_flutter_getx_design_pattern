import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shv_flutter_getx_design_pattern/app/moduls/auth/register/register_controller.dart';
import 'package:shv_flutter_getx_design_pattern/app/widgets/custom_button_widget.dart';
import 'package:shv_flutter_getx_design_pattern/app/widgets/custom_input_widget.dart';

class RegisterView extends GetView<RegisterController> {
  const RegisterView({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          title: Text(
            "Register",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700),
          ),
          iconTheme: IconThemeData(color: Colors.white),
          backgroundColor: Colors.red,
        ),
        body: Container(
          padding: EdgeInsetsGeometry.symmetric(horizontal: 16, vertical: 35),
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Row(
                  children: [
                    Expanded(
                        child: CustomInputWidget(
                          controller: controller.firstNameController.value,
                          label: "First Name", hinText: "First Name",
                        )
                    ),
                    const SizedBox(width: 10,),
                    Expanded(
                        child: CustomInputWidget(
                          controller: controller.lastNameController.value,
                          label: "Last Name", hinText: "Last Name",
                        ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                CustomInputWidget(
                  controller: controller.usernameController.value,
                  label: "User Name", hinText: "Enter Your Username",
                ),
                const SizedBox(height: 16),
                CustomInputWidget(
                  controller: controller.emailController.value,
                  label: "Email", hinText: "Enter Your Email",
                ),
                const SizedBox(height: 16),
                CustomInputWidget(
                  controller: controller.phoneNumberController.value,
                  label: "Phone Number", hinText: "Enter Your Phone Number",
                ),
                const SizedBox(height: 16),
                CustomInputWidget(
                  controller: controller.passwordController.value,
                  label: "Password", hinText: "Enter Your Password",
                  obscureText: controller.isPasswordHidden.value,
                  suffixIcon: IconButton(
                      icon: Icon(
                        controller.isPasswordHidden.value
                            ? Icons.visibility_off
                            : Icons.visibility
                      ),
                    onPressed: controller.togglePasswordVisibility,
                  ),
                ),
                const SizedBox(height: 16),
                CustomInputWidget(
                  controller: controller.confirmPasswordController.value,
                  label: "Confirm Password", hinText: "Enter Your Confirm Password",
                  obscureText: controller.isPasswordHidden.value,
                  suffixIcon: IconButton(
                    icon: Icon(
                        controller.isPasswordHidden.value
                            ? Icons.visibility_off
                            : Icons.visibility
                    ),
                    onPressed: controller.togglePasswordVisibility,
                  ),
                ),
                const SizedBox(height: 16),
                CustomButtonWidget(
                  loading: controller.loading.value,
                  label: "Register",
                  onClick: () {
                    controller.onRegister();
                  },
                ),
                const SizedBox(height: 20),
                TextButton(
                  onPressed: () => Get.back(),
                  child: const Text("Already you have an account? Login"),
                ),
              ],
            ),
          ),
        ),
      );
    });
  }
}
