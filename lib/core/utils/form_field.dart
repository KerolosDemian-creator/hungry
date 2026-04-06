import 'package:flutter/material.dart';
import 'package:hungry/core/utils/assets.dart';

class AuthFormField extends StatelessWidget {
  const AuthFormField({
    super.key,
    required this.text,
    required this.controller,
    required this.formValidator,
  });
  final String text;
  final TextEditingController controller;
  final String? Function(String?) formValidator;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      style: Styles.styleRoboto15,
      validator: formValidator,
      controller: controller,
      decoration: InputDecoration(
        label: Text(text, style: Styles.styleInter15),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Colors.white),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Colors.white),
        ),
      ),
    );
  }
}
