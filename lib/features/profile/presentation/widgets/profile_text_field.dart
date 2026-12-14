import 'package:flutter/material.dart';

class ProfileTextField extends StatelessWidget {
  const ProfileTextField({super.key, required this.label, required this.initialValue,  this.obscureText=false});

  final String label;
  final String initialValue;
  final bool obscureText;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      initialValue: initialValue,
      obscureText: obscureText,
      style: Theme.of(context).textTheme.bodyMedium,
      decoration: InputDecoration(
        labelText: label,
      ));
  }
}