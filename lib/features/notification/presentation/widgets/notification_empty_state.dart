import 'package:agent_app/common/widgets/custom_text.dart';
import 'package:agent_app/core/constants/app_colors.dart' show AppColors;
import 'package:agent_app/core/helper_function/responsive_extension.dart';
import 'package:flutter/material.dart';

class NotificationEmptyState extends StatelessWidget {
  const NotificationEmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.notifications_off_outlined,
            size: context.r(56),
            color: AppColors.grayColor,
          ),
          SizedBox(height: context.h(12)),
          CustomText(
            text: 'No notifications yet',
            fontSize: context.sp(14),
            color: AppColors.textColor,
          ),
        ],
      ),
    );
  }
}