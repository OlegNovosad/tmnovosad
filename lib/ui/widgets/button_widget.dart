import 'package:flutter/material.dart';
import 'package:tmnovosad/main.dart';

class ButtonWidget extends StatelessWidget {
  final Function()? onPressed;
  final String title;

  const ButtonWidget({super.key, required this.title, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        elevation: 0,
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        minimumSize: Size(double.infinity, 56),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
      onPressed: onPressed,
      child: Text(title),
    );
  }
}
