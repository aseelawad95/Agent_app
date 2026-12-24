import 'package:agent_app/common/widgets/custom_text.dart';
import 'package:agent_app/core/constants/app_colors.dart';
import 'package:agent_app/core/helper_function/responsive_extension.dart';
import 'package:flutter/material.dart';

class StatCard extends StatelessWidget {
  const StatCard({
    super.key,
    required this.icon,
    required this.value,
    required this.label,
  });

  final IconData icon;
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: context.h(14)),
      decoration: BoxDecoration(
        color: AppColors.textFieldColor,
        borderRadius: BorderRadius.circular(context.r(14)),
      ),
      child: Column(
        children: [
          Icon(icon, size: context.w(20), color: AppColors.primaryColor),
          SizedBox(height: context.h(6)),
          CustomText(
            text: value,
            color: AppColors.primaryColor,
            fontSize: context.sp(15),
            fontWeight: FontWeight.w700,
          ),
          SizedBox(height: context.h(2)),
          CustomText(
            text: label,
            color: AppColors.textColor,
            fontSize: context.sp(11),
          ),
        ],
      ),
    );
  }
}