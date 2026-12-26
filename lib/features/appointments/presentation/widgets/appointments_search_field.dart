import 'package:agent_app/core/constants/app_colors.dart';
import 'package:agent_app/core/helper_function/responsive_extension.dart';
import 'package:flutter/material.dart';



class AppointmentSearchField extends StatelessWidget {
  const AppointmentSearchField({super.key, required this.onChanged});

  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return TextField(
      onChanged: onChanged,
      textInputAction: TextInputAction.search,
      style: TextStyle(fontSize: context.sp(14),
       color: AppColors.primaryColor),
      decoration: InputDecoration(
        hintText: 'Search by customer or property',
        hintStyle: TextStyle(
          fontSize: context.sp(14),
          color: AppColors.textColor,
        ),
        prefixIcon: Icon(
          Icons.search,
          size: context.sp(20),
          color: AppColors.textColor,
        ),
        filled: true,
        fillColor: AppColors.textFieldColor,
        contentPadding: EdgeInsets.symmetric(vertical: context.h(14)),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(context.r(12)),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}

