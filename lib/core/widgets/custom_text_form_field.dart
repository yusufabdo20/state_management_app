import 'package:flutter/material.dart';

class CustomTextFormField extends StatelessWidget {
  const CustomTextFormField({
    super.key,
    required this.labelText,
    required this.controller,
    this.keybaordType = TextInputType.name,
    this.isPassword = false,
    this.validation,
  });
  final String labelText;
  final TextEditingController controller;
  final TextInputType? keybaordType;
  final bool isPassword;
  final String? Function(String?)? validation;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: TextFormField(
        controller: controller,
        obscureText: isPassword,
        decoration: InputDecoration(
          labelText: labelText,
          hintText: 'Enter your $labelText',
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: Colors.green),
          ),
        ),
        keyboardType: keybaordType,
        validator: validation,
      ),
    );
  }
}
