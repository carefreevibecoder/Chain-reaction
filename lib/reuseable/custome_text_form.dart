import 'package:flutter/material.dart';

class CustomeTextForm extends StatelessWidget {
  final String hint;
  final double? borderRadius;
  final Color? fillColor;
  final bool? obsecure;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  const CustomeTextForm({
    super.key,
    this.borderRadius,
    this.fillColor,
    this.obsecure,
    this.controller,
    this.validator,
    required this.hint,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: validator,
      controller: controller,
      obscureText: obsecure ?? false,
      decoration: InputDecoration(
        hintText: hint,
        filled: true,
        fillColor: fillColor,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius ?? 20),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
