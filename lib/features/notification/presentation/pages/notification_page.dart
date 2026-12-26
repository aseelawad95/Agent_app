import 'package:agent_app/common/widgets/custom_text.dart';
import 'package:agent_app/core/constants/app_colors.dart';
import 'package:agent_app/features/home/presentation/pages/root.dart';
import 'package:agent_app/features/notification/presentation/bloc/get_notification/get_notification_cubit.dart';
import 'package:agent_app/features/notification/presentation/widgets/error_view.dart';
import 'package:agent_app/features/notification/presentation/widgets/notification_card.dart';
import 'package:agent_app/features/notification/presentation/widgets/notification_empty_state.dart';
import 'package:agent_app/service_locator.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class NotificationPage extends StatelessWidget {
  const NotificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      // .value ما بسكر الـ cubit لما تطلع من الصفحة
      value: sl<GetNotificationCubit>()..getAllNotification(),
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          leading: IconButton(
            onPressed: () => _goBack(context),
            icon: const Icon(CupertinoIcons.arrow_left),
          ),
          title: CustomText(
            text: 'Notifications',
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppColors.primaryText,
          ),
        ),
        body: BlocBuilder<GetNotificationCubit, GetNotificationState>(
          builder: (context, state) {
            if (state is GetNotificationLoading ||
                state is GetNotificationInitial) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is GetNotificationError) {
              return ErrorView(
                message: state.message,
                onRetry: () =>
                    context.read<GetNotificationCubit>().getAllNotification(),
              );
            }

            if (state is GetNotificationLoaded) {
              if (state.notification.isEmpty) {
                return const NotificationEmptyState();
              }

              return RefreshIndicator(
                onRefresh: () =>
                    context.read<GetNotificationCubit>().getAllNotification(),
                child: ListView.separated(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  itemCount: state.notification.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 10),
                  itemBuilder: (context, index) {
                    return NotificationCard(
                      notification: state.notification[index],
                    );
                  },
                ),
              );
            }

            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }

  void _goBack(BuildContext context) {
    if (Navigator.canPop(context)) {
      Navigator.pop(context);
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const Root()),
      );
    }
  }
}