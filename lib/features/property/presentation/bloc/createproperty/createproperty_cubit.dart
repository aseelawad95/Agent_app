import 'package:agent_app/features/property/domain/entities/create_property.dart';
import 'package:agent_app/features/property/domain/entities/property.dart';
import 'package:agent_app/features/property/domain/usecase/create_property_usecase.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';


part 'createproperty_state.dart';

class CreatepropertyCubit extends Cubit<CreatepropertyState> {
 
final CreatePropertyUseCase createPropertyUseCase;

    CreatepropertyCubit(this.createPropertyUseCase) : super(CreatepropertyInitial());

  

  Future<void> createProperty(CreatePropertyParams params) async {
  emit(CreatepropertyLoading());

  final result = await createPropertyUseCase.call(param: params);

  result.fold(
    (failure) => emit(CreatepropertyError(failure.message.toString())),
    (property) => emit(CreatepropertyLoaded(property)),
  );
}
  
}
