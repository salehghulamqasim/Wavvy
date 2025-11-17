import 'package:flutter/material.dart';

class CustomTextFormField extends StatelessWidget {
  const CustomTextFormField(
      {super.key,
      this.obscureText,
      required this.hintText,
      this.prefixIcon,
      this.validator,
      required this.controller});
  final bool? obscureText;
  final String hintText;
  final Widget? prefixIcon;
  final String? Function(String?)? validator;
  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      shadowColor: const Color.fromARGB(255, 193, 192, 192),
      elevation: 4,
      borderRadius: BorderRadius.circular(30),
      child: TextFormField(
        textAlign: TextAlign.center,
        controller: controller,
        obscureText: obscureText ?? false,
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: const TextStyle(color: Colors.grey, fontSize: 16),
          prefixIcon: prefixIcon ?? const SizedBox.shrink(),
          contentPadding:
              const EdgeInsets.symmetric(vertical: 16.0, horizontal: 16.0),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
            borderSide: BorderSide.none,
          ),
          filled: true,
          fillColor: Colors.white,
        ),
        validator: validator,
      ),
    );
  }
}
