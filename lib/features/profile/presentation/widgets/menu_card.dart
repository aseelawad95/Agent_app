import 'package:agent_app/common/widgets/custom_text.dart';
import 'package:agent_app/core/constants/app_colors.dart';
import 'package:agent_app/core/helper_function/responsive_extension.dart';
import 'package:agent_app/features/profile/presentation/widgets/surface_card.dart';
import 'package:flutter/material.dart';

class MenuCard extends StatelessWidget {
  const MenuCard({
    super.key,
    required this.icon,
    required this.label,
    this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(context.cardRadius),
      child: SurfaceCard(
        child: Row(
          children: [
            Container(
              width: context.w(40),
              height: context.w(40),
              decoration: BoxDecoration(
                color: AppColors.fourthColor.withValues(alpha: 0.15),
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                color: AppColors.fourthColor,
                size: context.r(20),
              ),
            ),
            SizedBox(width: context.md),
            Expanded(
              child: CustomText(
                text: label,
                fontSize: context.sp(14),
                fontWeight: FontWeight.w600,
                color: AppColors.primaryColor,
              ),
            ),
            Icon(
              Icons.chevron_right,
              color: AppColors.textColor,
              size: context.r(24),
            ),
          ],
        ),
      ),
    );
  }
}