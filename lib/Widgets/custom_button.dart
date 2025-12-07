import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  VoidCallback onPressed;
  String text;
  CustomButton({super.key, required this.onPressed, required this.text});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(onPressed: onPressed, child: Text(text,style: TextStyle(color: Colors.black),),style: ElevatedButton.styleFrom(
      backgroundColor: Colors.amber
    ),);
  }
}
