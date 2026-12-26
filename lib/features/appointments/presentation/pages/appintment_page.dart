
import 'package:agent_app/features/appointments/domain/usecase/appointment_usecase.dart';
import 'package:agent_app/features/appointments/presentation/bloc/changeStatus/change_appointment_status_cubit.dart';
import 'package:agent_app/features/appointments/presentation/bloc/getAppointments/get_appointments_cubit.dart';
import 'package:agent_app/features/appointments/presentation/widgets/appointment_view.dart';
import 'package:agent_app/service_locator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AppointmentsPage extends StatelessWidget {
  const AppointmentsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => GetAppointmentsCubit(sl<GetAppointmentsUseCase>())
            ..getAppointments(),
        ),
        BlocProvider(
          create: (_) => ChangeAppointmentStatusCubit(
            sl<ChangeAppointmentStatusUseCase>(),
          ),
        ),
      ],
      child: const AppointmentsView(),
    );
  }
}