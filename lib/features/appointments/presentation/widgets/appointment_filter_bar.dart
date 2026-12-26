import 'package:agent_app/common/widgets/custom_text.dart';
import 'package:agent_app/core/constants/app_colors.dart';
import 'package:agent_app/core/helper_function/responsive_extension.dart';
import 'package:agent_app/features/appointments/domain/entities/appointment.dart';
import 'package:flutter/material.dart';

class AppointmentFilterBar extends StatelessWidget {
  const AppointmentFilterBar({
    super.key,
    required this.appointments,
    required this.selected,
    required this.onSelected,
  });

  final List<Appointment> appointments;
  final AppointmentStatus? selected;
  final ValueChanged<AppointmentStatus?> onSelected;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: EdgeInsets.symmetric(horizontal: context.w(16)),
      child: Row(
        spacing: context.w(8),
        children: [
          for (final status in [null, ...AppointmentStatus.values])
            _chip(context, status),
        ],
      ),
    );
  }

  Widget _chip(BuildContext context, AppointmentStatus? status) {
    final isSelected = status == selected;
    final count = status == null
        ? appointments.length
        : appointments.where((a) => a.status == status).length;
    final radius = BorderRadius.circular(context.r(10));

    return Material(
      color: isSelected ? AppColors.primaryColor : Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: radius,
        side: BorderSide(
          color: isSelected ? AppColors.primaryColor : AppColors.dividerColor,
        ),
      ),
      child: InkWell(
        borderRadius: radius,
        onTap: () => onSelected(status),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: context.w(14),
            vertical: context.h(9),
          ),
          child: CustomText(
            text: '${status?.label ?? 'All'} ($count)',
            fontSize: context.sp(13),
            fontWeight: FontWeight.w600,
            color: isSelected ? Colors.white : AppColors.textColor,
          ),
        ),
      ),
    );
  }
}