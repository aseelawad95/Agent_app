import 'package:agent_app/features/property/domain/entities/property.dart';
import 'package:agent_app/features/property/domain/entities/property_filter.dart';
import 'package:agent_app/features/property/domain/usecase/property_usecase.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'getproperty_state.dart';

class GetPropertyCubit extends Cubit<GetPropertyState> {
  GetPropertyCubit(this.propertyUseCase) : super(GetpropertyInitial());

  final PropertyUseCase propertyUseCase;

  PropertyFilterParams _currentFilter = const PropertyFilterParams();
  PropertyFilterParams get currentFilter => _currentFilter;

  Future<void> getAllProperties() async {
    emit(GetpropertyLoading());
    final result = await propertyUseCase.call();
    if (isClosed) return;

    result.fold(
      (failure) => emit(GetpropertyError(failure.message.toString())),
      (properties) => emit(GetpropertyLoaded(properties)),
    );
  }

  Future<void> applyFilters(PropertyFilterParams filter) async {
    _currentFilter = filter;
    emit(GetpropertyLoading());
    final result = await propertyUseCase.call(param: filter);
    if (isClosed) return;

    result.fold(
      (failure) => emit(GetpropertyError(failure.message.toString())),
      (properties) => emit(GetpropertyLoaded(properties)),
    );
  }

  Future<void> searchByKeyword(String keyword) async {
    final trimmed = keyword.trim();
    await applyFilters(
      _currentFilter.copyWith(
        search: true,
        keyword: trimmed.isEmpty ? null : trimmed,
        clearKeyword: trimmed.isEmpty,
      ),
    );
  }

  Future<void> resetFilters() async {
    _currentFilter = const PropertyFilterParams();
    await getAllProperties();
  }
}