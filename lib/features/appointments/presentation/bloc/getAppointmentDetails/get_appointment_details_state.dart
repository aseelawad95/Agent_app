part of 'get_appointment_details_cubit.dart';

abstract class GetAppointmentDetailsState extends Equatable {
  const GetAppointmentDetailsState();

  @override
  List<Object?> get props => [];
}

class DetailsInitial extends GetAppointmentDetailsState {}

class DetailsLoading extends GetAppointmentDetailsState {}

class DetailsLoaded extends GetAppointmentDetailsState {
  final AppointmentEntity appointment;

  const DetailsLoaded(this.appointment);

  @override
  List<Object?> get props => [appointment];
}

class DetailsError extends GetAppointmentDetailsState {
  final String message;

  const DetailsError(this.message);

  @override
  List<Object?> get props => [message];
}
