import 'package:agent_app/common/widgets/custom_text.dart';
import 'package:agent_app/core/constants/app_colors.dart';
import 'package:agent_app/core/helper_function/responsive_extension.dart';
import 'package:flutter/material.dart';

class LogoutButton extends StatelessWidget {
  const LogoutButton({super.key, required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: context.h(52),
      child: OutlinedButton.icon(
        onPressed: onTap,
        style: OutlinedButton.styleFrom(
          backgroundColor: Colors.white,
          side: BorderSide(color: AppColors.dangerBackground),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(context.buttonRadius),
          ),
        ),
        icon: Icon(
          Icons.logout,
          color: AppColors.dangerColor,
          size: context.r(18),
        ),
        label: CustomText(
          text: 'Logout',
          fontSize: context.sp(14),
          fontWeight: FontWeight.w600,
          color: AppColors.dangerColor,
        ),
      ),
    );
  }
}