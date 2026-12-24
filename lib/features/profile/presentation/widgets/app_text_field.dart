import 'package:agent_app/core/constants/app_colors.dart';
import 'package:agent_app/core/helper_function/responsive_extension.dart';
import 'package:flutter/material.dart';

class AppTextField extends StatelessWidget {
  const AppTextField({
    super.key,
    required this.controller,
    this.keyboardType,
  });

  final TextEditingController controller;
  final TextInputType? keyboardType;

  @override
  Widget build(BuildContext context) {
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(context.fieldRadius),
      borderSide: BorderSide.none,
    );

    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      style: TextStyle(
        fontSize: context.sp(14),
        color: AppColors.primaryColor,
      ),
      decoration: InputDecoration(
        filled: true,
        fillColor: AppColors.textFieldColor,
        contentPadding: EdgeInsets.symmetric(
          horizontal: context.md,
          vertical: context.h(14),
        ),
        border: border,
        enabledBorder: border,
        focusedBorder: border,
      ),
    );
  }
}