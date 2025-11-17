import 'package:flutter/material.dart';

class CustomSearchBar extends StatelessWidget {
  const CustomSearchBar(
      {super.key, this.controller, this.onSubmitted, this.prefixIcon});
  final TextEditingController? controller;
  final void Function(String)? onSubmitted;
  final Widget? prefixIcon;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      autofocus: true,
      cursorHeight: 20,
      onSubmitted: onSubmitted,
      textAlign: TextAlign.right,
      decoration: InputDecoration(
        prefixIcon: prefixIcon,
        hintText: "البحث",
        hintStyle: const TextStyle(color: Colors.grey),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderSide: BorderSide.none,
          borderRadius: BorderRadius.circular(50),
        ),
      ),
    );
  }
}
