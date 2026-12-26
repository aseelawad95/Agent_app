import 'package:agent_app/features/appointments/domain/entities/appointment.dart';
import 'package:agent_app/features/appointments/domain/usecase/appointment_usecase.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'get_appointment_details_state.dart';

class GetAppointmentDetailsCubit extends Cubit<GetAppointmentDetailsState> {
  final GetAppointmentByIdUseCase getByIdUseCase;

  GetAppointmentDetailsCubit(this.getByIdUseCase) : super(DetailsInitial());

  Future<void> getAppointment(int id) async {
    emit(DetailsLoading());

    final result = await getByIdUseCase.call(param: id);
    if (isClosed) return;

    result.fold(
      (failure) => emit(DetailsError(failure.message.toString())),
      (appointment) => emit(DetailsLoaded(appointment)),
    );
  }
}
