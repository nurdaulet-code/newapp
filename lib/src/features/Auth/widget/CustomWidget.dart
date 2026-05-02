import 'package:flutter/material.dart';
import 'package:newapp/src/core/color/Appcolors.dart';

class CustomWidget extends StatelessWidget {
  final String hintText;
  final TextEditingController controller;
  final bool obscureText;

  const CustomWidget({
    super.key,
    required this.hintText,
    required this.controller,
    this.obscureText = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscureText: obscureText,
      cursorColor: Appcolors.black,
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle:  TextStyle(color: Colors.grey),
        enabledBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: Appcolors.grey),
        ),
        focusedBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: Appcolors.black),
        ),
      ),
    );
  }
}