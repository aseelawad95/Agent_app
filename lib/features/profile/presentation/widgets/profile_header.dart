import 'package:agent_app/common/widgets/custom_text.dart';
import 'package:agent_app/core/constants/app_colors.dart';
import 'package:agent_app/core/helper_function/responsive_extension.dart';
import 'package:flutter/material.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({
    super.key,
    required this.name,
    required this.email,
  });

  final String name;
  final String email;

  @override
  Widget build(BuildContext context) {
    final trimmedName = name.trim();
    final firstLetter = trimmedName.isNotEmpty
        ? trimmedName.characters.first.toUpperCase()
        : '?';

    return Column(
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            CircleAvatar(
              radius: context.r(44),
              backgroundColor: AppColors.primaryColor.withValues(alpha: 0.5),
              child: Text(
                firstLetter,
                style: TextStyle(
                  fontSize: context.sp(32),
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),
            Positioned(
              bottom: 0,
              right: 0,
              child: Container(
                padding: EdgeInsets.all(context.w(6)),
                decoration: BoxDecoration(
                  color: AppColors.primaryColor,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.edit,
                  size: context.r(14),
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: context.sm),
        CustomText(
          text: name,
          fontSize: context.sp(18),
          fontWeight: FontWeight.w600,
          color: AppColors.primaryColor,
        ),
        SizedBox(height: context.h(2)),
        CustomText(
          text: email,
          fontSize: context.sp(13),
          fontWeight: FontWeight.w400,
          color: AppColors.textColor,
        ),
      ],
    );
  }
}