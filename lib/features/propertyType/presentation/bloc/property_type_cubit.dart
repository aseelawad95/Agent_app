import 'package:agent_app/features/propertyType/domain/entities/property_type.dart';
import 'package:agent_app/features/propertyType/domain/usecase/property_type_usecase.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';


part 'property_type_state.dart';

class PropertyTypeCubit extends Cubit<PropertyTypeState> {
  final PropertyTypeUseCase propertyTypeUseCase;

  PropertyTypeCubit(this.propertyTypeUseCase) : super(PropertyTypeInitial());

  Future<void> getAllPropertyTypes() async {
    if (isClosed) return;
    emit(PropertyTypeLoading());

    final result = await propertyTypeUseCase.call();

    if (isClosed) return;

    result.fold(
      (failure) => emit(PropertyTypeError(failure.message.toString())),
      (propertyType) => emit(PropertyTypeLoaded(propertyType)),
    );
  }

  void selectPropertyType(int? id) {
    final current = state;
    if (current is PropertyTypeLoaded) {
      final newId = current.selectedTypeId == id ? null : id;
      emit(PropertyTypeLoaded(current.propertyType, selectedTypeId: newId));
    }
  }
}