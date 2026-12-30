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
    final canChange = appointment.status.nextStatuses.isNotEmpty;

    return Material(
      color: Colors.white,
      elevation: 4,
      shadowColor: Colors.black26,
      borderRadius: BorderRadius.circular(context.r(14)),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.all(context.w(12)),
          child: Column(
            children: [
              _header(context),
              SizedBox(height: context.h(12)),
              _details(context),
              if (canChange) ..._footer(context),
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
          child: _text(
            context,
            appointment.date.cardLabel,
            size: 12,
            weight: FontWeight.w500,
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
              _text(
                context,
                appointment.propertyTitle,
                size: 15,
                weight: FontWeight.w700,
                color: AppColors.primaryColor,
              ),
              SizedBox(height: context.h(4)),
              _text(
                context,
                appointment.price.asJod,
                size: 16,
                weight: FontWeight.w800,
                color: AppColors.secondaryText,
              ),
              SizedBox(height: context.h(4)),
              _text(context, appointment.customerName),
              _text(context, appointment.customerPhone),
            ],
          ),
        ),
      ],
    );
  }

  List<Widget> _footer(BuildContext context) {
    return [
      SizedBox(height: context.h(12)),
      Divider(height: 1, color: AppColors.dividerColor),
      Align(
        alignment: Alignment.centerRight,
        child: TextButton(
          onPressed: onChangeStatus,
          child: _text(
            context,
            'Change status',
            size: 13,
            weight: FontWeight.w700,
            color: AppColors.primaryColor,
          ),
        ),
      ),
    ];
  }

  Widget _image(BuildContext context) {
    final size = context.w(72);
    final url = appointment.imageUrl;

    return ClipRRect(
      borderRadius: BorderRadius.circular(context.r(10)),
      child: SizedBox.square(
        dimension: size,
        child: url == null
            ? _placeholder()
            : Image.network(
                url,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => _placeholder(),
              ),
      ),
    );
  }

  Widget _placeholder() {
    return ColoredBox(
      color: AppColors.thirdColor,
      child: Icon(Icons.home_work_outlined, color: AppColors.primaryColor),
    );
  }

  Widget _text(
    BuildContext context,
    String text, {
    double size = 12,
    FontWeight weight = FontWeight.w400,
    Color? color,
  }) {
    return CustomText(
      text: text,
      fontSize: context.sp(size),
      fontWeight: weight,
      color: color ?? AppColors.textColor,
    );
  }
}