import 'package:agent_app/common/widgets/custom_text.dart';
import 'package:agent_app/core/constants/app_colors.dart';
import 'package:agent_app/core/helper_function/responsive_extension.dart';
import 'package:agent_app/features/appointments/domain/entities/appointment.dart';
import 'package:flutter/material.dart';

class StatusBadge extends StatelessWidget {
  const StatusBadge({super.key, required this.status});

  final AppointmentStatus status;

  @override
  Widget build(BuildContext context) {
    final (background, foreground) = switch (status) {
      AppointmentStatus.pending => (
          AppColors.secondaryColor.withValues(alpha: 0.5),
          AppColors.textAmber,
        ),
      AppointmentStatus.confirmed => (
          AppColors.thirdColor,
          AppColors.primaryColor,
        ),
      AppointmentStatus.completed => (
          AppColors.dividerColor,
          AppColors.textColor,
        ),
      AppointmentStatus.cancelled => (
          AppColors.dangerBackground,
          AppColors.dangerColor,
        ),
    };

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: context.w(12),
        vertical: context.h(5),
      ),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(context.r(8)),
      ),
      child: CustomText(
        text: status.label,
        fontSize: context.sp(12),
        fontWeight: FontWeight.w700,
        color: foreground,
      ),
    );
  }
}