import 'package:flutter/material.dart';

class CustomInputWidget extends StatelessWidget {
  String? hinText, label;
  bool obscureText;
  Widget? suffixIcon;
  TextEditingController? controller;

  CustomInputWidget({
    super.key,
    this.controller,
    this.hinText,
    this.label,
    this.obscureText = false,
    this.suffixIcon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 15),
      child: TextField(
        controller: controller,
        obscureText: obscureText,
        decoration: InputDecoration(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(10)),
            borderSide: BorderSide(width: 2, color: Colors.red),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(10)),
            borderSide: BorderSide(width: 2, color: Colors.red),
          ),
          suffixIcon: suffixIcon,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(10)),
            borderSide: BorderSide(width: 2, color: Colors.red),
          ),
          hintText: hinText ?? "",
          label: Text(label ?? ""),
        ),
      ),
    );
  }
}
