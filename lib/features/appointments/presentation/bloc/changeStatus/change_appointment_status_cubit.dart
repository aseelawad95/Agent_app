import 'package:agent_app/features/appointments/domain/entities/appointment.dart';
import 'package:agent_app/features/appointments/domain/usecase/appointment_usecase.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'change_appointment_status_state.dart';

class ChangeAppointmentStatusCubit extends Cubit<ChangeAppointmentStatusState> {
  final ChangeAppointmentStatusUseCase changeStatusUseCase;

  ChangeAppointmentStatusCubit(this.changeStatusUseCase)
      : super(ChangeStatusInitial());

  Future<void> changeStatus(int id, AppointmentStatus status) async {
    emit(ChangeStatusLoading());

    final result = await changeStatusUseCase.call(
      param: ChangeStatusParams(id: id, status: status),
    );
    if (isClosed) return;

    result.fold(
      (failure) => emit(ChangeStatusError(failure.message.toString())),
      (_) => emit(ChangeStatusSuccess(id, status)),
    );
  }
}