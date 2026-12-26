import 'package:agent_app/features/appointments/domain/entities/appointment.dart';
import 'package:agent_app/features/appointments/domain/usecase/appointment_usecase.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'get_appointments_state.dart';

class GetAppointmentsCubit extends Cubit<GetAppointmentsState> {
  final GetAppointmentsUseCase getAppointmentsUseCase;

  GetAppointmentsCubit(this.getAppointmentsUseCase)
      : super(GetAppointmentsInitial());

  Future<void> getAppointments({bool isRefresh = false}) async {
    if (!isRefresh) emit(GetAppointmentsLoading());

    final result = await getAppointmentsUseCase.call();
    if (isClosed) return;

    result.fold(
      (failure) => emit(GetAppointmentsError(failure.message.toString())),
      (appointments) => emit(GetAppointmentsLoaded(appointments)),
    );
  }

  void updateStatus(int id, AppointmentStatus status) {
    final current = state;
    if (current is! GetAppointmentsLoaded) return;

    emit(GetAppointmentsLoaded([
      for (final a in current.appointments)
        a.id == id ? a.copyWith(status: status) : a,
    ]));
  }
}