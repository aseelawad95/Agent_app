part of 'change_appointment_status_cubit.dart';

abstract class ChangeAppointmentStatusState extends Equatable {
  const ChangeAppointmentStatusState();

  @override
  List<Object?> get props => [];
}

class ChangeStatusInitial extends ChangeAppointmentStatusState {}

class ChangeStatusLoading extends ChangeAppointmentStatusState {}

class ChangeStatusSuccess extends ChangeAppointmentStatusState {
  final int id;
  final AppointmentStatus status;

  const ChangeStatusSuccess(this.id, this.status);

  @override
  List<Object?> get props => [id, status];
}

class ChangeStatusError extends ChangeAppointmentStatusState {
  final String message;

  const ChangeStatusError(this.message);

  @override
  List<Object?> get props => [message];
}
