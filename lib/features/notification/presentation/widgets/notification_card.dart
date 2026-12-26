import 'package:agent_app/common/widgets/custom_text.dart';
import 'package:agent_app/core/constants/app_colors.dart';
import 'package:agent_app/core/helper_function/responsive_extension.dart';
import 'package:agent_app/features/notification/domain/entities/notification_entity.dart';
import 'package:agent_app/features/notification/presentation/widgets/notification_ui_helpers.dart';
import 'package:flutter/material.dart';

class NotificationCard extends StatelessWidget {
  const NotificationCard({super.key, required this.notification});

  final NotificationEntity notification;

  @override
  Widget build(BuildContext context) {
    final isUnread = !notification.isRead;
    final typeColor = notificationTypeColor(notification.type);

    return Container(
      padding: EdgeInsets.all(context.w(14)),
      decoration: BoxDecoration(
        color: isUnread ? Colors.white : Colors.white.withOpacity(0.6),
        borderRadius: BorderRadius.circular(context.r(16)),
        border: Border.all(
          color: isUnread
              ? AppColors.secondaryColor.withOpacity(0.5)
              : AppColors.textFieldColor,
        ),
        boxShadow: isUnread
            ? [
                BoxShadow(
                  color: AppColors.primaryColor.withOpacity(0.06),
                  blurRadius: context.r(10),
                  offset: Offset(0, context.h(4)),
                ),
              ]
            : null,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: context.r(42),
            height: context.r(42),
            decoration: BoxDecoration(
              color: typeColor.withOpacity(0.12),
              shape: BoxShape.circle,
            ),
            child: Icon(
              notificationTypeIcon(notification.type),
              color: typeColor,
              size: context.r(22),
            ),
          ),
          SizedBox(width: context.w(12)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: CustomText(
                        text: notification.title,
                        fontSize: context.sp(14),
                        fontWeight: FontWeight.w600,
                        color: AppColors.primaryText,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    if (isUnread)
                      Container(
                        width: context.r(8),
                        height: context.r(8),
                        margin: EdgeInsets.only(left: context.w(6)),
                        decoration: BoxDecoration(
                          color: AppColors.fourthColor,
                          shape: BoxShape.circle,
                        ),
                      ),
                  ],
                ),
                SizedBox(height: context.xs),
                CustomText(
                  text: notification.message,
                  fontSize: context.sp(13),
                  color: AppColors.textColor,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: context.sm),
                CustomText(
                  text: formatNotificationTime(notification.createdOn),
                  fontSize: context.sp(11),
                  color: AppColors.grayColor,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}