import 'package:agent_app/common/widgets/custom_text.dart';
import 'package:agent_app/core/constants/app_colors.dart';
import 'package:agent_app/core/helper_function/responsive_extension.dart';
import 'package:agent_app/features/appointments/domain/entities/appointment.dart';
import 'package:agent_app/features/appointments/presentation/bloc/changeStatus/change_appointment_status_cubit.dart';
import 'package:agent_app/features/appointments/presentation/bloc/getAppointments/get_appointments_cubit.dart';
import 'package:agent_app/features/appointments/presentation/widgets/appointment_card.dart';
import 'package:agent_app/features/appointments/presentation/widgets/appointment_filter_bar.dart';
import 'package:agent_app/features/appointments/presentation/widgets/appointments_search_field.dart';
import 'package:agent_app/features/notification/presentation/bloc/get_notification/get_notification_cubit.dart';
import 'package:agent_app/features/notification/presentation/pages/notification_page.dart';
import 'package:agent_app/features/notification/presentation/widgets/notification_bell_icon.dart';
import 'package:agent_app/service_locator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AppointmentsView extends StatefulWidget {
  const AppointmentsView({super.key});

  @override
  State<AppointmentsView> createState() => _AppointmentsViewState();
}

class _AppointmentsViewState extends State<AppointmentsView> {
  String _query = '';
  AppointmentStatus? _filter;

  @override
  Widget build(BuildContext context) {
    return BlocListener<
      ChangeAppointmentStatusCubit,
      ChangeAppointmentStatusState
    >(
      listener: (context, state) {
        if (state is ChangeStatusSuccess) {
          context.read<GetAppointmentsCubit>().updateStatus(
            state.id,
            state.status,
          );
        } else if (state is ChangeStatusError) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.message)));
        }
      },
      child: Scaffold(
        backgroundColor: const Color(0xffF7F9FC),
        appBar: AppBar(
          backgroundColor: Colors.white,
          surfaceTintColor: Colors.transparent,
          centerTitle: true,
          title: CustomText(
            text: 'Appointments',
            fontSize: context.sp(17),
            fontWeight: FontWeight.w700,
            color: AppColors.primaryColor,
          ),
          actions: [
            Padding(
              padding: EdgeInsets.only(right: context.w(16)),
              child: Center(
                child: BlocProvider.value(
                  value: sl<GetNotificationCubit>(),
                  child: const NotificationBellIcon(),
                ),
              ),
            ),
          ],
        ),
        body: BlocBuilder<GetAppointmentsCubit, GetAppointmentsState>(
          builder: (context, state) {
            if (state is GetAppointmentsError) return _error(state.message);
            if (state is GetAppointmentsLoaded) {
              return _content(state.appointments);
            }
            return const Center(child: CircularProgressIndicator());
          },
        ),
      ),
    );
  }

  Widget _error(String message) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(message, textAlign: TextAlign.center),
          TextButton(
            onPressed: () =>
                context.read<GetAppointmentsCubit>().getAppointments(),
            child: const Text('Try again'),
          ),
        ],
      ),
    );
  }

  Widget _content(List<AppointmentEntity> appointments) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.all(context.w(16)),
          child: AppointmentSearchField(
            onChanged: (value) => setState(() => _query = value),
          ),
        ),
        AppointmentFilterBar(
          appointments: appointments,
          selected: _filter,
          onSelected: (status) => setState(() => _filter = status),
        ),
        Expanded(
          child: RefreshIndicator(
            color: AppColors.primaryColor,
            onRefresh: () => context
                .read<GetAppointmentsCubit>()
                .getAppointments(isRefresh: true),
            child: _list(appointments),
          ),
        ),
      ],
    );
  }

  Widget _list(List<AppointmentEntity> appointments) {
    final query = _query.trim().toLowerCase();
    final filtered = appointments.where((a) {
      return (_filter == null || a.status == _filter) &&
          (a.customerName.toLowerCase().contains(query) ||
              a.propertyTitle.toLowerCase().contains(query));
    }).toList()..sort((a, b) => a.date.compareTo(b.date));

    final groups = <DateTime, List<AppointmentEntity>>{};
    for (final a in filtered) {
      groups.putIfAbsent(DateUtils.dateOnly(a.date), () => []).add(a);
    }

    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: EdgeInsets.all(context.w(16)),
      children: [
        if (groups.isEmpty) const Center(child: Text('No appointments found')),
        for (final MapEntry(key: day, value: items) in groups.entries) ...[
          Padding(
            padding: EdgeInsets.only(bottom: context.h(10)),
            child: CustomText(
              text: '${day.headerLabel}  (${items.length})',
              fontSize: context.sp(14),
              fontWeight: FontWeight.w700,
              color: AppColors.primaryColor,
            ),
          ),
          for (final appointment in items)
            Padding(
              padding: EdgeInsets.only(bottom: context.h(12)),
              child: AppointmentCard(
                key: ValueKey(appointment.id),
                appointment: appointment,
                onChangeStatus: () => _pickStatus(appointment),
              ),
            ),
        ],
      ],
    );
  }

  Future<void> _pickStatus(AppointmentEntity appointment) async {
    final cubit = context.read<ChangeAppointmentStatusCubit>();
    if (cubit.state is ChangeStatusLoading) return;

    final status = await showModalBottomSheet<AppointmentStatus>(
      context: context,
      showDragHandle: true,
      builder: (sheetContext) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (final next in appointment.status.nextStatuses)
              ListTile(
                title: Text('Mark as ${next.label.toLowerCase()}'),
                onTap: () => Navigator.pop(sheetContext, next),
              ),
          ],
        ),
      ),
    );

    if (status != null && mounted) {
      cubit.changeStatus(appointment.id, status);
    }
  }
}
