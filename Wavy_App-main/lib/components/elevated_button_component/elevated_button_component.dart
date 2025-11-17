import 'package:flutter/material.dart';

class CustomElevatedButton extends StatelessWidget {
  const CustomElevatedButton(
      {super.key,
      required this.onPressed,
      required this.backgroundColor,
      required this.text,
      required this.textColor,
      this.fontSize});
  final void Function() onPressed;
  final Color backgroundColor;
  final String text;
  final Color textColor;
  final double? fontSize;
  @override
  Widget build(BuildContext context) {
    return Container(
        width: 300,
        decoration: BoxDecoration(
            color: const Color(0xff897AFB),
            boxShadow: [
              BoxShadow(
                  color: Colors.black.withAlpha(40),
                  blurRadius: 4,
                  offset: const Offset(0, 6))
            ],
            borderRadius: BorderRadius.circular(30)),
        child: ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
              fixedSize: const Size.fromHeight(53),
              backgroundColor: backgroundColor,
              shadowColor: Colors.grey,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(31))),
          child: Center(
              child: Text(text,
                  style: TextStyle(color: textColor, fontSize: fontSize))),
        ));
  }
}
