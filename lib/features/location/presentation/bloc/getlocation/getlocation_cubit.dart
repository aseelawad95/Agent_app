import 'package:agent_app/features/location/domain/usecase/location_usecase.dart';
import 'package:agent_app/features/property/domain/entities/location.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';


part 'getlocation_state.dart';

class GetlocationCubit extends Cubit<GetlocationState> {
  

   final LocationUseCase locationUseCase;

  GetlocationCubit(this.locationUseCase) : super(GetlocationInitial());

  Future<void> getAllLocations() async {
    if (isClosed) return;
    emit(GetlocationLoading());

    final result = await locationUseCase.call();

    if (isClosed) return;

    result.fold(
      (failure) => emit(GetlocationError(failure.message.toString())),
      (locations) => emit(GetlocationLoaded(locations)),
    );
  }
}
