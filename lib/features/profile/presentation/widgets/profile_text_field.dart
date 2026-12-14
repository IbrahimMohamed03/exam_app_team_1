import 'package:flutter/material.dart';

class ProfileTextField extends StatelessWidget {
  const ProfileTextField({super.key, required this.label,  this.obscureText=false, required this.controller});

  final String label;

  final bool obscureText;
  final TextEditingController controller;


  @override
  Widget build(BuildContext context) {
    return TextFormField(
     
      obscureText: obscureText,
      controller: controller,
      style: Theme.of(context).textTheme.bodyMedium,
      decoration: InputDecoration(
        labelText: label,
      ));
  }
}