import 'package:agent_app/common/widgets/custom_text.dart';
import 'package:agent_app/core/constants/app_colors.dart';
import 'package:agent_app/core/helper_function/responsive_extension.dart';
import 'package:agent_app/features/appointments/domain/entities/appointment.dart';
import 'package:agent_app/features/appointments/presentation/widgets/status_badge.dart';
import 'package:flutter/material.dart';


class AppointmentCard extends StatelessWidget {
  const AppointmentCard({
    super.key,
    required this.appointment,
    required this.onChangeStatus,
    this.onTap,
  });

  final Appointment appointment;
  final VoidCallback onChangeStatus;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(context.r(14));
    final canChange = appointment.status.nextStatuses.isNotEmpty;

    return Material(
      color: Colors.white,
      borderRadius: radius,
      child: InkWell(
        borderRadius: radius,
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.all(context.w(12)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _header(context),
              SizedBox(height: context.h(12)),
              _details(context),
              if (canChange) ...[
                SizedBox(height: context.h(12)),
                Divider(height: 1, color: AppColors.dividerColor),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: onChangeStatus,
                    child: CustomText(
                      text: 'Change status',
                      fontSize: context.sp(13),
                      fontWeight: FontWeight.w700,
                      color: AppColors.primaryColor,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _header(BuildContext context) {
    return Row(
      children: [
        Icon(
          Icons.schedule,
          size: context.sp(15),
          color: AppColors.primaryColor,
        ),
        SizedBox(width: context.w(6)),
        Expanded(
          child: CustomText(
            text: appointment.date.cardLabel,
            fontSize: context.sp(12),
            fontWeight: FontWeight.w500,
            color: AppColors.textColor,
          ),
        ),
        StatusBadge(status: appointment.status),
      ],
    );
  }

  Widget _details(BuildContext context) {
    return Row(
      children: [
        _image(context),
        SizedBox(width: context.w(12)),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(
                text: appointment.propertyTitle,
                fontSize: context.sp(15),
                fontWeight: FontWeight.w700,
                color: AppColors.primaryColor,
              ),
              SizedBox(height: context.h(4)),
              CustomText(
                text: appointment.price.asJod,
                fontSize: context.sp(16),
                fontWeight: FontWeight.w800,
                color: AppColors.secondaryText,
              ),
              SizedBox(height: context.h(4)),
              CustomText(
                text: appointment.customerName,
                fontSize: context.sp(12),
                fontWeight: FontWeight.w400,
                color: AppColors.textColor,
              ),
              CustomText(
                text: appointment.customerPhone,
                fontSize: context.sp(12),
                fontWeight: FontWeight.w400,
                color: AppColors.textColor,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _image(BuildContext context) {
    final size = context.w(72);
    final url = appointment.imageUrl;
    final placeholder = Container(
      width: size,
      height: size,
      color: AppColors.thirdColor,
      child: Icon(Icons.home_work_outlined, color: AppColors.primaryColor),
    );

    return ClipRRect(
      borderRadius: BorderRadius.circular(context.r(10)),
      child: url == null
          ? placeholder
          : Image.network(
              url,
              width: size,
              height: size,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => placeholder,
            ),
    );
  }
}

