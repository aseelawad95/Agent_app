part of 'get_appointments_cubit.dart';

abstract class GetAppointmentsState extends Equatable {
  const GetAppointmentsState();

  @override
  List<Object?> get props => [];
}

class GetAppointmentsInitial extends GetAppointmentsState {}

class GetAppointmentsLoading extends GetAppointmentsState {}

class GetAppointmentsLoaded extends GetAppointmentsState {
  final List<AppointmentEntity> appointments;

  const GetAppointmentsLoaded(this.appointments);

  @override
  List<Object?> get props => [appointments];
}

class GetAppointmentsError extends GetAppointmentsState {
  final String message;

  const GetAppointmentsError(this.message);

  @override
  List<Object?> get props => [message];
}
