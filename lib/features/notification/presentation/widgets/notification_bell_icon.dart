import 'package:agent_app/common/widgets/custom_text.dart';
import 'package:agent_app/core/constants/app_colors.dart';
import 'package:agent_app/core/helper_function/responsive_extension.dart';
import 'package:agent_app/features/notification/presentation/bloc/get_notification/get_notification_cubit.dart';
import 'package:agent_app/features/notification/presentation/pages/notification_page.dart';
import 'package:agent_app/service_locator.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class NotificationBellIcon extends StatefulWidget {
  const NotificationBellIcon({super.key});

  @override
  State<NotificationBellIcon> createState() => _NotificationBellIconState();
}

class _NotificationBellIconState extends State<NotificationBellIcon> {
  final _cubit = sl<GetNotificationCubit>();

  @override
  void initState() {
    super.initState();
    _cubit.getAllNotification();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        await Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const NotificationPage()),
        );
        if (mounted) _cubit.getAllNotification();
      },
      child: BlocBuilder<GetNotificationCubit, GetNotificationState>(
        bloc: _cubit,
        buildWhen: (_, state) => state is GetNotificationLoaded,
        builder: (context, state) {
          final unreadCount = state is GetNotificationLoaded
              ? state.notification.where((n) => !n.isRead).length
              : 0;

          return Stack(
            clipBehavior: Clip.none,
            children: [
              const Icon(CupertinoIcons.bell, color: Colors.black),
              if (unreadCount > 0)
                Positioned(
                  right: -context.r(4),
                  top: -context.r(4),
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: context.w(5)),
                    constraints: BoxConstraints(
                      minWidth: context.r(16),
                      minHeight: context.r(16),
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.dangerColor,
                      borderRadius: BorderRadius.circular(context.r(8)),
                    ),
                    alignment: Alignment.center,
                    child: CustomText(
                      text: unreadCount > 9 ? '9+' : '$unreadCount',
                      fontSize: context.sp(10),
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}